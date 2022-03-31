From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python Updates 2022-03-30
Date: Thu, 31 Mar 2022 08:12:55 +0000
Message-ID: <166489.rc839307784@nixpkgs.nixlore.dev>
In-Reply-To: <166489.patch.e65e2be6a76f@nixpkgs.nixlore.dev>
References: <166489@nixpkgs.nixlore.dev> <166489.patch.e65e2be6a76f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166489#discussion_r839307784
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/werkzeug/default.nix b/pkgs/development/python-modules/werkzeug/default.nix
> @@ -5,22 +5,23 @@
> [...]
>  
>  buildPythonPackage rec {
>    pname = "werkzeug";
> -  version = "2.0.3";
> +  version = "2.1.0";
>    format = "setuptools";
>  
>    disabled = pythonOlder "3.6";

```suggestion
  disabled = pythonOlder "3.7";
```
