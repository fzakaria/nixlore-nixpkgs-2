From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fractal: fix build due to git dependencies in Cargo.lock
Date: Fri, 31 Mar 2023 16:18:41 +0000
Message-ID: <224093.r1367238090@nixpkgs.nixlore.dev>
In-Reply-To: <224093@nixpkgs.nixlore.dev>
References: <224093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224093#pullrequestreview-1367238090
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested building locally, waiting for ofborg to double check. And another concern: does the updateScript still work?

Edit: `nix-update` seems to have support for this.
