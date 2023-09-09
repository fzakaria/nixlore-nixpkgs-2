From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grocy: 4.0.2 -> 4.0.3
Date: Sat, 09 Sep 2023 19:07:55 +0000
Message-ID: <254213.rc1320631728@nixpkgs.nixlore.dev>
In-Reply-To: <254213.patch.53b6cabfc1a0@nixpkgs.nixlore.dev>
References: <254213@nixpkgs.nixlore.dev> <254213.patch.53b6cabfc1a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254213#discussion_r1320631728
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/grocy/default.nix b/pkgs/servers/grocy/default.nix
> @@ -2,11 +2,11 @@
> [...]
>    pname = "grocy";
> -  version = "4.0.2";
> +  version = "4.0.3";
>  
>    src = fetchurl {
>      url = "https://github.com/grocy/grocy/releases/download/v${version}/grocy_${version}.zip";
> -    sha256 = "sha256-ZhXfZKmfg8lSzEAGIj7LMIfvaHG1FY5j+/OpOCTxm3c=";
> +    sha256 = "sha256-KBTsi634SolgA01eRthMuWx7DIF7rhvJSPxiHyuKSR8=";

```suggestion
    hash = "sha256-KBTsi634SolgA01eRthMuWx7DIF7rhvJSPxiHyuKSR8=";
```
