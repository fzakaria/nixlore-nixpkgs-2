From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] razergenie: 0.8.1 -> 0.9.0
Date: Sat, 16 Jan 2021 19:30:26 +0000
Message-ID: <106090.rc559016782@nixpkgs.nixlore.dev>
In-Reply-To: <106090.patch.e922efa23e97@nixpkgs.nixlore.dev>
References: <106090@nixpkgs.nixlore.dev> <106090.patch.e922efa23e97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106090#discussion_r559016782
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/razergenie/default.nix b/pkgs/applications/misc/razergenie/default.nix
> @@ -35,7 +35,7 @@ in stdenv.mkDerivation {
>      homepage = "https://github.com/z3ntu/RazerGenie";
>      description = "Qt application for configuring your Razer devices under GNU/Linux";
>      license = licenses.gpl3;

Might want to update the license to gpl3only or gpl3plus.
