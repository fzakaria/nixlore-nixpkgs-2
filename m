From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.service-identity: 18.1.0 -> 21.1.0
Date: Thu, 26 Aug 2021 12:23:04 +0000
Message-ID: <129886.rc696576548@nixpkgs.nixlore.dev>
In-Reply-To: <129886.patch.da48970e5c6f@nixpkgs.nixlore.dev>
References: <129886@nixpkgs.nixlore.dev> <129886.patch.da48970e5c6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129886#discussion_r696576548
X-GitHub-Login: SuperSandro2000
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

```suggestion
```
or do we need it for python 2.7?
