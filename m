From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.markupsafe: 2.1.0 -> 2.1.1; python3Packages.jinja2: 3.0.3 -> 3.1.1
Date: Tue, 29 Mar 2022 22:38:49 +0000
Message-ID: <164269.rc837964697@nixpkgs.nixlore.dev>
In-Reply-To: <164269.patch.5f900c3f704c@nixpkgs.nixlore.dev>
References: <164269@nixpkgs.nixlore.dev> <164269.patch.5f900c3f704c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164269#discussion_r837964697
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/markupsafe/default.nix b/pkgs/development/python-modules/markupsafe/default.nix
> @@ -7,13 +7,13 @@
>  
>  buildPythonPackage rec {
>    pname = "markupsafe";
> -  version = "2.1.0";
> +  version = "2.1.1";
>    disabled = pythonOlder "3.6";

```suggestion
  disabled = pythonOlder "3.7";
```

https://github.com/pallets/markupsafe/blob/2.1.1/setup.cfg#L36=
