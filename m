From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.prophet: init at 1.1.4
Date: Wed, 12 Jul 2023 01:59:29 +0000
Message-ID: <242952.rc1260471279@nixpkgs.nixlore.dev>
In-Reply-To: <242952.patch.7845969b448d@nixpkgs.nixlore.dev>
References: <242952@nixpkgs.nixlore.dev> <242952.patch.7845969b448d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242952#discussion_r1260471279
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lunarcalendar/default.nix b/pkgs/development/python-modules/lunarcalendar/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +, python-dateutil
> +, ephem
> +, pytz
> +
> +, pytestCheckHook
> +}:
> +buildPythonPackage rec {
> +  pname = "LunarCalendar";

```suggestion
  pname = "lunarcalendar";
```
`pname` should be lowercase.
https://nixos.org/manual/nixpkgs/stable/#sec-package-naming
