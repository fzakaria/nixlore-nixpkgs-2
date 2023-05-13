From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tensorboard: 2.11.0 -> 2.13.0
Date: Sat, 13 May 2023 18:58:17 +0000
Message-ID: <227957.rc1193025943@nixpkgs.nixlore.dev>
In-Reply-To: <227957.patch.71987f43cb4c@nixpkgs.nixlore.dev>
References: <227957@nixpkgs.nixlore.dev> <227957.patch.71987f43cb4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227957#discussion_r1193025943
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorboard/default.nix b/pkgs/development/python-modules/tensorboard/default.nix
> @@ -24,15 +23,15 @@
>  
>  buildPythonPackage rec {
>    pname = "tensorboard";
> -  version = "2.11.0";
> +  version = "2.12.2";

```suggestion
  version = "2.13.0";
```
Any reason not to?
