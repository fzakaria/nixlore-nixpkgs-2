From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.imageio: 2.22.0 -> 2.22.1
Date: Tue, 11 Oct 2022 17:02:06 +0000
Message-ID: <194243.rc992578181@nixpkgs.nixlore.dev>
In-Reply-To: <194243.patch.7548a378a971@nixpkgs.nixlore.dev>
References: <194243@nixpkgs.nixlore.dev> <194243.patch.7548a378a971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194243#discussion_r992578181
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/imageio/default.nix b/pkgs/development/python-modules/imageio/default.nix
> @@ -16,11 +16,11 @@
>  
>  buildPythonPackage rec {
>    pname = "imageio";
> -  version = "2.22.0";
> +  version = "2.22.1";
>    disabled = isPy27;

```suggestion
  disabled = pythonOlder "3.7";
```
