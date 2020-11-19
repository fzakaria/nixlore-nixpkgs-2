From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.zha-quirks: 0.0.45 -> 0.0.46
Date: Thu, 19 Nov 2020 04:09:40 +0000
Message-ID: <104227.rc526581912@nixpkgs.nixlore.dev>
In-Reply-To: <104227.patch.f4347d683f6e@nixpkgs.nixlore.dev>
References: <104227@nixpkgs.nixlore.dev> <104227.patch.f4347d683f6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104227#discussion_r526581912
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/zha-quirks/default.nix b/pkgs/development/python-modules/zha-quirks/default.nix
> @@ -1,13 +1,14 @@
> [...]
>  
>  buildPythonPackage rec {
>    pname = "zha-quirks";
>    version = "0.0.45";
>  
> -  nativeBuildInputs = [ pytest ];
> +  #nativeBuildInputs = [ pytest ];
>    buildInputs = [ aiohttp zigpy ];

these are python packages, should be propagatedBuildInputs
```suggestion
  propagatedBuildInputs = [ aiohttp zigpy ];
```
