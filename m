From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kio-admin: add meta
Date: Wed, 08 Feb 2023 14:46:12 +0000
Message-ID: <215307.rc1100238644@nixpkgs.nixlore.dev>
In-Reply-To: <215307.patch.85dac16ffb10@nixpkgs.nixlore.dev>
References: <215307@nixpkgs.nixlore.dev> <215307.patch.85dac16ffb10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215307#discussion_r1100238644
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/kio-admin/default.nix b/pkgs/tools/filesystems/kio-admin/default.nix
> @@ -14,4 +14,12 @@ stdenv.mkDerivation rec {
>  
>    nativeBuildInputs = [ cmake extra-cmake-modules wrapQtAppsHook ];
>    buildInputs = [ qtbase kio ki18n polkit-qt ];
> +
> +  meta = with lib; {
> +    description = "Manage files as administrator using the admin:// KIO protocol.";

IIRC the contributing guide tells us to not add dots at the end of the description
