From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] KDE Gear: 22.12 -> 23.04
Date: Fri, 17 Mar 2023 23:47:05 +0000
Message-ID: <221733.rc1140830804@nixpkgs.nixlore.dev>
In-Reply-To: <221733.patch.0f538b4dff0b@nixpkgs.nixlore.dev>
References: <221733@nixpkgs.nixlore.dev> <221733.patch.0f538b4dff0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221733#discussion_r1140830804
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/kde/kongress.nix b/pkgs/applications/kde/kongress.nix
> @@ -0,0 +1,15 @@
> +{ mkDerivation
> +, lib
> +, extra-cmake-modules
> +}:
> +
> +mkDerivation {
> +  pname = "kongress";
> +  meta = {

please move meta to the end
