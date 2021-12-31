From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libredirect fails to build on aarch64-darwin
Date: Fri, 31 Dec 2021 02:11:55 +0000
Message-ID: <152667.c1003241245@nixpkgs.nixlore.dev>
In-Reply-To: <152667@nixpkgs.nixlore.dev>
References: <152667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152667#issuecomment-1003241245
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you running a multi-user setup? If so, then the architecture of the client doesn't matter if you don't relaunch nix-daemon with the native aarch64 version as well. But either way, this seems to be an issue.
