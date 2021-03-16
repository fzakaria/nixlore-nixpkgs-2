From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goffice: 0.10.48 -> 0.10.49
Date: Tue, 16 Mar 2021 07:39:15 +0000
Message-ID: <116498.c800030055@nixpkgs.nixlore.dev>
In-Reply-To: <116498@nixpkgs.nixlore.dev>
References: <116498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116498#issuecomment-800030055
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116498` at d9177240 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- abiword <https://gist.github.com/fbe3b429cae6801e993c8d94d0092a60>
- gnumeric <https://gist.github.com/f02642093bd2cc86137b1fb46deabea9>
- goffice <https://gist.github.com/63e00575bae8094c927777286268dc50>
- nip2 <https://gist.github.com/bdaceca39ab848b7dad4ac589e8d2bf5>

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/goffice/default.nix:32:3:
```
   |
32 |   meta = {
   |   ^
```
