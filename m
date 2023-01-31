From: "zendo" <zendo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-musicfox: init at 3.6.1
Date: Tue, 31 Jan 2023 02:23:32 +0000
Message-ID: <213399.rc1091361330@nixpkgs.nixlore.dev>
In-Reply-To: <213399.rc1091344361@nixpkgs.nixlore.dev>
References: <213399@nixpkgs.nixlore.dev> <213399.rc1091344361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213399#discussion_r1091361330
X-GitHub-Login: zendo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/go-musicfox/default.nix b/pkgs/applications/audio/go-musicfox/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +, buildGoModule
> +, clangStdenv
> +, pkg-config
> +, alsa-lib
> +, flac
> +}:
> +
> +buildGoModule.override { stdenv = clangStdenv; } rec {

```
› nix log /nix/store/xs7a0m2clzbvrmfxf2xsqk9wq6cka78v-go-musicfox-3.6.1.drv
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/g38dbphhq31jlvqhqhbd39bs336pbrfb-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
@nix { "action": "setPhase", "phase": "buildPhase" }
building
Building subPackage ./cmd/musicfox.go
# github.com/cocoonlife/goflac
gcc: error: language objective-c not recognized
gcc: error: language objective-c not recognized
```
