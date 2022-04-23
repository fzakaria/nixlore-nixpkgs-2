From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] all-packages.nix: add stdenvBootstrapTools to top-level.nix
Date: Sat, 23 Apr 2022 04:55:57 +0000
Message-ID: <168650.c1107361774@nixpkgs.nixlore.dev>
In-Reply-To: <168650@nixpkgs.nixlore.dev>
References: <168650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168650#issuecomment-1107361774
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nits:
- Our [release.nix](https://github.com/NixOS/nixpkgs/blob/79d81ff4a8/pkgs/top-level/release.nix#L168) calls this `stdenvBootstrapTools`, so perhaps reuse the same name?
- This PR's code won't work on *-darwin.  Maybe that would be confusing, as we actually do have the tools for those platforms as well?  (and e.g. OfBorg does support the platforms)
