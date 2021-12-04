From: "leo60228" <leo60228@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] asusctl: init at 4.0.6
Date: Sat, 04 Dec 2021 03:00:53 +0000
Message-ID: <147786.rc762376785@nixpkgs.nixlore.dev>
In-Reply-To: <147786.patch.aeb936593cc3@nixpkgs.nixlore.dev>
References: <147786@nixpkgs.nixlore.dev> <147786.patch.aeb936593cc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147786#discussion_r762376785
X-GitHub-Login: leo60228
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/asusctl/default.nix b/pkgs/tools/misc/asusctl/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +  cargoHash = "sha256-OHg6W4qc3cxMygWfW3OzS3x9aGYocakDxBDZONHV1PI=";
> +
> +  # Use default phases since the build scripts install systemd services, udev rules, ... too
> +  makeFlags = [ "prefix=${placeholder "out"}" "configdir=${placeholder "out"}/etc" ];
> +  buildPhase = "buildPhase";
> +  installPhase = "installPhase";
> +
> +

```suggestion

```
