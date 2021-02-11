From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gimpPlugins.fourier: fix loading
Date: Thu, 11 Feb 2021 02:05:56 +0000
Message-ID: <112700.c777162060@nixpkgs.nixlore.dev>
In-Reply-To: <112700@nixpkgs.nixlore.dev>
References: <112700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112700#issuecomment-777162060
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112700` at 32d3da48 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- gimpPlugins.gimplensfun <https://gist.github.com/25f9eb6c04c52e07ae5235179a82ac90>
- glimpsePlugins.gimplensfun <https://gist.github.com/6a69302b04d7277865ad40c10fbfbb4f>

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/graphics/gimp/plugins/default.nix:209:7:
```
    |
209 |       maintainers = [ ];
    |       ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/graphics/gimp/plugins/default.nix:199:5:
```
    |
199 |     installPhase = "
    |     ^
```
