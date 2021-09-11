From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bandwidth: 1.9.4 -> 1.10.1, enable on arm
Date: Sat, 11 Sep 2021 20:02:36 +0000
Message-ID: <137154.rc706663681@nixpkgs.nixlore.dev>
In-Reply-To: <137154.patch.a45c76d73ddb@nixpkgs.nixlore.dev>
References: <137154@nixpkgs.nixlore.dev> <137154.patch.a45c76d73ddb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137154#discussion_r706663681
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/bandwidth/default.nix b/pkgs/tools/misc/bandwidth/default.nix
> @@ -31,7 +51,7 @@ stdenv.mkDerivation rec {
>      homepage = "https://zsmith.co/bandwidth.html";
>      description = "Artificial benchmark for identifying weaknesses in the memory subsystem";
>      license = licenses.gpl2Plus;
> -    platforms = platforms.x86;
> +    platforms = platforms.x86 ++ platforms.arm ++ platforms.aarch64;

This looks more like unix or all.
