From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] omorfi: init at 0.9.9
Date: Mon, 19 Jun 2023 21:59:43 +0000
Message-ID: <238378.rc1234511428@nixpkgs.nixlore.dev>
In-Reply-To: <238378@nixpkgs.nixlore.dev>
References: <238378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238378#discussion_r1234511428
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/hfst/hfst-python.nix b/pkgs/development/libraries/hfst/hfst-python.nix
> @@ -0,0 +1,33 @@
> [...]
> +, icu
> +, swig
> +, pkgs
> +}:
> +
> +pkgs.python3Packages.buildPythonPackage {
> +  inherit (hfst) src;
> +  inherit (hfst) version;

```suggestion
  inherit (hfst) src version;
```
