From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.hcloud: 1.12.0 -> 1.13.0
Date: Sat, 17 Jul 2021 11:03:21 +0000
Message-ID: <130369.rc671672430@nixpkgs.nixlore.dev>
In-Reply-To: <130369.patch.530be5f4593a@nixpkgs.nixlore.dev>
References: <130369@nixpkgs.nixlore.dev> <130369.patch.530be5f4593a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130369#discussion_r671672430
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hcloud/default.nix b/pkgs/development/python-modules/hcloud/default.nix
> @@ -12,11 +12,11 @@
>  
>  buildPythonPackage rec {
>    pname = "hcloud";
> -  version = "1.12.0";
> +  version = "1.13.0";

```suggestion
  version = "1.13.0";
  disabled = isPy27;
```

Instead of in python-packages.nix, disable it here.
