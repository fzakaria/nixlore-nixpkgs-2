From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dotnetPackages.Fantomas: 1.6.0 -> 4.4.0
Date: Sat, 05 Jun 2021 02:44:15 +0000
Message-ID: <125747.c855171099@nixpkgs.nixlore.dev>
In-Reply-To: <125747@nixpkgs.nixlore.dev>
References: <125747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125747#issuecomment-855171099
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125747` at 9314f5d0 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- dotnetPackages.Fantomas

  4 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/top-level/dotnet-packages.nix:35:5:
```
   |
35 |     baseName = "Fantomas";
   |     ^
```
- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/build-support/build-dotnet-package/default.nix:20:7:
```
   |
20 |       name = "${baseName}-${version}";
   |       ^
```
Near pkgs/top-level/dotnet-packages.nix:36:5:
```
   |
36 |     version = "4.4.0";
   |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/top-level/dotnet-packages.nix:35:5:
```
   |
35 |     baseName = "Fantomas";
   |     ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

makeWrapper is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/build-support/build-dotnet-package/default.nix:23:7:
```
   |
23 |       buildInputs = [
   |       ^
```
