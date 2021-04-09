From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drumgizmo: 0.9.18.1 -> 0.9.19
Date: Fri, 09 Apr 2021 20:54:39 +0000
Message-ID: <118929.rc610899639@nixpkgs.nixlore.dev>
In-Reply-To: <118929.patch.6f2cc4b839ef@nixpkgs.nixlore.dev>
References: <118929@nixpkgs.nixlore.dev> <118929.patch.6f2cc4b839ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118929#discussion_r610899639
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/drumgizmo/default.nix b/pkgs/applications/audio/drumgizmo/default.nix
> @@ -3,24 +3,14 @@
> [...]
>      url = "https://www.drumgizmo.org/releases/${pname}-${version}/${pname}-${version}.tar.gz";
> -    sha256 = "0bpbkzcr3znbwfdk79c14n5k5hh80iqlk2nc03q95vhimbadk8k7";
> +    sha256 = "18x28vhif0c97xz02k22xwqxxig6fi6j0356mlz2vf7vb25z69kl";
>    };
>  
> -  patches = [
> -    # Fix build for lv2 1.18.0
> -    (fetchpatch {

Please remove fetchpatch from inputs.
