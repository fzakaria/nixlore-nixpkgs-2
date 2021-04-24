From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] GlobalProtect-OpenConnect: init at 1.2.6
Date: Sat, 24 Apr 2021 09:45:09 +0000
Message-ID: <106465.rc619636531@nixpkgs.nixlore.dev>
In-Reply-To: <106465.patch.e2b7cfedd6cf@nixpkgs.nixlore.dev>
References: <106465@nixpkgs.nixlore.dev> <106465.patch.e2b7cfedd6cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106465#discussion_r619636531
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/globalprotect-openconnect/default.nix b/pkgs/tools/networking/globalprotect-openconnect/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    substituteInPlace GPService/gpservice.h \
> +      --replace /usr/local/bin/openconnect ${openconnect}/bin/openconnect;
> +  '';
> +
> +  meta = with lib; {
> +    description = "GlobalProtect VPN client (GUI) for Linux based on OpenConnect that supports SAML auth mode";
> +    homepage = "https://github.com/yuezk/GlobalProtect-openconnect";
> +    license = licenses.gpl3;

gpl3Plus or gpl3Only?
