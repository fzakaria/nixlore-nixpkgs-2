From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.service-identity: 18.1.0 -> 21.1.0
Date: Mon, 30 Aug 2021 12:02:47 +0000
Message-ID: <129886.rc698427216@nixpkgs.nixlore.dev>
In-Reply-To: <129886.rc696576548@nixpkgs.nixlore.dev>
References: <129886@nixpkgs.nixlore.dev> <129886.rc696576548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129886#discussion_r698427216
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/service_identity/default.nix b/pkgs/development/python-modules/service_identity/default.nix
> @@ -1,37 +1,47 @@
> [...]
> -  ] ++ lib.optionals (pythonOlder "3.3") [ ipaddress ];
> +    attrs
> +    cryptography
> +    idna
> +    pyasn1
> +    pyasn1-modules
> +  ] ++ lib.optionals (pythonOlder "3.3") [
> +    ipaddress

Personally I really don't care for Python 2.7 but upstream still does. They dropped support for Python 3.4 with this release while still supporting Python 2.7.
