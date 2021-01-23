From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] plasma5: 5.20 -> 5.21
Date: Sat, 23 Jan 2021 12:16:08 +0000
Message-ID: <110536.rc563145847@nixpkgs.nixlore.dev>
In-Reply-To: <110536.patch.46804ad8ef60@nixpkgs.nixlore.dev>
References: <110536@nixpkgs.nixlore.dev> <110536.patch.46804ad8ef60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110536#discussion_r563145847
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/plasma-5/ksysguard.nix b/pkgs/desktops/plasma-5/ksysguard.nix
> @@ -12,6 +13,6 @@ mkDerivation {
>    nativeBuildInputs = [ extra-cmake-modules kdoctools ];
>    buildInputs = [
>      kconfig kcoreaddons kitemviews knewstuff kiconthemes libksysguard
> -    kdelibs4support ki18n libcap libpcap lm_sensors
> +    kdelibs4support ki18n libcap libpcap lm_sensors kdeFrameworks.networkmanager-qt libnl

Generally we do not want to pass in one level lower than the package. Not sure if this is a common pattern in kde though.
