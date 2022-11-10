From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [Backport release-22.05] poetry2nix: 1.31.0 -> 1.36.0
Date: Thu, 10 Nov 2022 20:12:18 +0000
Message-ID: <200496.c1310840169@nixpkgs.nixlore.dev>
In-Reply-To: <200496@nixpkgs.nixlore.dev>
References: <200496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200496#issuecomment-1310840169
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like parts of the tree outside of `pkgs/development/tools/poetry2nix` would be necessary for this to build. I'll try going slower, splitting this into several PRs.
