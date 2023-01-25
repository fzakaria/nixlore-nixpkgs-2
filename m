From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] corrscope: 0.8.0 -> 0.8.1
Date: Wed, 25 Jan 2023 18:41:43 +0000
Message-ID: <193339.c1404062672@nixpkgs.nixlore.dev>
In-Reply-To: <193339@nixpkgs.nixlore.dev>
References: <193339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193339#issuecomment-1404062672
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because the package itself is designed to work on non-Darwin, it's just supposed to be a stub. Fixing the package seems better than carrying around a hack, and rediscovering it in case another package depends on this.
