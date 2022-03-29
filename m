From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.markupsafe: 2.1.0 -> 2.1.1; python3Packages.jinja2: 3.0.3 -> 3.1.1
Date: Tue, 29 Mar 2022 22:41:08 +0000
Message-ID: <164269.rc837965820@nixpkgs.nixlore.dev>
In-Reply-To: <164269.patch.cf98a9d92791@nixpkgs.nixlore.dev>
References: <164269@nixpkgs.nixlore.dev> <164269.patch.cf98a9d92791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164269#discussion_r837965820
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jinja2/default.nix b/pkgs/development/python-modules/jinja2/default.nix
> @@ -10,12 +10,12 @@
>  
>  buildPythonPackage rec {
>    pname = "Jinja2";
> -  version = "3.0.3";
> +  version = "3.1.1";
>    disabled = pythonOlder "3.6";

```suggestion
  disabled = pythonOlder "3.7";
```
https://github.com/pallets/jinja/blob/3.1.1/setup.cfg#L36=
