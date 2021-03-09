From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resolv_wrapper: 1.1.6 -> 1.1.7
Date: Tue, 09 Mar 2021 18:01:13 +0000
Message-ID: <115555.c794240560@nixpkgs.nixlore.dev>
In-Reply-To: <115555@nixpkgs.nixlore.dev>
References: <115555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115555#issuecomment-794240560
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115555` at 1316ac01 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- resolv_wrapper <https://gist.github.com/36958d354f5a02efc04a579d53758703>

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/resolv_wrapper/default.nix:13:3:
```
   |
13 |   meta = with lib; {
   |   ^
```
