From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk3: support cross-compilation
Date: Sun, 05 Dec 2021 06:15:41 +0000
Message-ID: <148618.c986173864@nixpkgs.nixlore.dev>
In-Reply-To: <148618@nixpkgs.nixlore.dev>
References: <148618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148618#issuecomment-986173864
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gobject-introspection seems to be causing the most troubles cross compiling anything gtk related. Dropping that from every rev dep does not seem to be a viable solution to me. Shall we fix that first instead, even at the cost of bringing in qemu-user. My attempt here: https://github.com/NickCao/nixpkgs/commit/976dddb5fdcb44efa932029cc41578b6a165dea7
