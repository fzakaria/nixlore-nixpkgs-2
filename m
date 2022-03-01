From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.google-cloud-monitoring: 2.8.0 -> 2.9.0
Date: Tue, 01 Mar 2022 07:55:09 +0000
Message-ID: <162313.rc816524249@nixpkgs.nixlore.dev>
In-Reply-To: <162313.patch.a7a609a42a31@nixpkgs.nixlore.dev>
References: <162313@nixpkgs.nixlore.dev> <162313.patch.a7a609a42a31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162313#discussion_r816524249
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/google-cloud-monitoring/default.nix b/pkgs/development/python-modules/google-cloud-monitoring/default.nix
> @@ -9,20 +9,34 @@
> [...]
>  
>  buildPythonPackage rec {
>    pname = "google-cloud-monitoring";
> -  version = "2.8.0";
> +  version = "2.9.0";
> +  format = "setuptools";
> +
> +  disabled = pythonOlder "3.6";

https://github.com/NixOS/nixpkgs/runs/5371661373?check_suite_focus=true

```suggestion
  disabled = pythonOlder "3.6";
```
