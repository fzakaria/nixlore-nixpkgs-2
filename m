From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] home-assistant: 2021.1.5 -> 2021.2.0
Date: Thu, 04 Feb 2021 08:33:26 +0000
Message-ID: <111785.rc570033524@nixpkgs.nixlore.dev>
In-Reply-To: <111785.patch.d153c3fd3396@nixpkgs.nixlore.dev>
References: <111785@nixpkgs.nixlore.dev> <111785.patch.d153c3fd3396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111785#discussion_r570033524
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
> @@ -99,10 +100,10 @@ in with py.pkgs; buildPythonApplication rec {
> [...]
> -    # From default_config. frontend, http, image, mobile_app and recorder components as well as
> -    # the auth.mfa_modules.totp module
> -    aiohttp-cors defusedxml distro emoji hass-frontend pynacl pillow pyotp
> -    pyqrcode sqlalchemy
> +    # From default_config. dhcp, frontend, http, image, mobile_app and
> +    # recorder components as well as the auth.mfa_modules.totp module
> +    aiohttp-cors aiohue defusedxml distro emoji hass-frontend pynacl pillow pyotp
> +    pyqrcode scapy sqlalchemy python-openzwave-mqtt

Why were these three added? Scapy makes sense for dhcp I guess, but the rest?
