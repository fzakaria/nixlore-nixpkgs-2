From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spaceFM: Avoid segfault when running under Wayland
Date: Wed, 10 Feb 2021 10:33:25 +0000
Message-ID: <112520.rc573616880@nixpkgs.nixlore.dev>
In-Reply-To: <112520.rc573584547@nixpkgs.nixlore.dev>
References: <112520@nixpkgs.nixlore.dev> <112520.rc573584547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112520#discussion_r573616880
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/spacefm/default.nix b/pkgs/applications/misc/spacefm/default.nix
> @@ -4,7 +4,7 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "spacefm";
> -  version = "1.0.6";
> +  version = "1.0.6-unstable-2021-02-09";

> Since there is no version bump but only a patch added, why do we need to change the version at all?

Yeah, right. We can just drop the version bump all together.
