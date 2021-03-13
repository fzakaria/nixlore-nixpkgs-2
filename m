From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fatrace: 0.16.1 -> 0.16.2
Date: Sat, 13 Mar 2021 05:08:11 +0000
Message-ID: <116140.c797868674@nixpkgs.nixlore.dev>
In-Reply-To: <116140@nixpkgs.nixlore.dev>
References: <116140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116140#issuecomment-797868674
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116140` at b819ab8a run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- fatrace <https://gist.github.com/d9386aad4d13ca468abfddbcddd119b6>

  2 suggestions:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

which is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/os-specific/linux/fatrace/default.nix:18:3:
```
   |
18 |   buildInputs = [ python3 which ];
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/os-specific/linux/fatrace/default.nix:27:3:
```
   |
27 |   meta = with lib; {
   |   ^
```
