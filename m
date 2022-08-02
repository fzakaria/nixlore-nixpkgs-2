From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pulseaudio: add darwin support
Date: Tue, 02 Aug 2022 14:41:56 +0000
Message-ID: <184329.rc935684141@nixpkgs.nixlore.dev>
In-Reply-To: <184329.rc935613743@nixpkgs.nixlore.dev>
References: <184329@nixpkgs.nixlore.dev> <184329.rc935613743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184329#discussion_r935684141
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/pulseaudio/default.nix b/pkgs/servers/pulseaudio/default.nix
> @@ -57,6 +61,9 @@ stdenv.mkDerivation rec {
>      ./0006-Only-use-version-script-on-GNU-ish-linkers.patch
>      ./0007-Adapt-undefined-link-args-per-linker.patch
>      ./0008-Use-correct-semaphore-on-darwin.patch
> +    ./0009-Do-not-include-cpuid.h-on-aarch64-darwin.patch
> +    ./0010-Enable-coreaudio-on-darwin.patch
> +    ./0011-Patch-link-args-on-darwin.patch

yeah, we can just send it to staging like we already do. Right now we could even send it to master since the builds are all new.
