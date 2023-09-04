From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python311Packages.cwl-upgrader: 1.2.8 -> 1.2.9, python311Packages.cwl-utils: 0.28 -> 0.29
Date: Mon, 04 Sep 2023 03:40:05 +0000
Message-ID: <253175.rc1314407394@nixpkgs.nixlore.dev>
In-Reply-To: <253175.patch.d0970dd97505@nixpkgs.nixlore.dev>
References: <253175@nixpkgs.nixlore.dev> <253175.patch.d0970dd97505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253175#discussion_r1314407394
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cwl-utils/default.nix b/pkgs/development/python-modules/cwl-utils/default.nix
> @@ -16,7 +16,7 @@
>  
>  buildPythonPackage rec {
>    pname = "cwl-utils";
> -  version = "0.28";
> +  version = "0.29";
>    format = "setuptools";
>  
>    disabled = pythonOlder "3.7";

```suggestion
  disabled = pythonOlder "3.8";
```
https://github.com/common-workflow-language/cwl-utils/blob/c4d4b2f9ad1afbe1d9503375f66f59e835da97fb/setup.py#L26
