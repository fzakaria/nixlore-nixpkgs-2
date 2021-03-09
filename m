From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] s3backer: 1.5.4 -> 1.6.1
Date: Tue, 09 Mar 2021 14:40:54 +0000
Message-ID: <115537.c793985100@nixpkgs.nixlore.dev>
In-Reply-To: <115537@nixpkgs.nixlore.dev>
References: <115537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115537#issuecomment-793985100
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115537` at 4ece68f5 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- s3backer <https://gist.github.com/bfd26ed28c2410d04552f9c8cb6768ac>

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/filesystems/s3backer/default.nix:24:3:
```
   |
24 |   meta = with lib; {
   |   ^
```
