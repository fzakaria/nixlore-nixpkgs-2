From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glmark2: 2017-09-01 -> 2021.02
Date: Wed, 09 Jun 2021 11:15:10 +0000
Message-ID: <125981.rc648203025@nixpkgs.nixlore.dev>
In-Reply-To: <125981.patch.ef12ba0d0469@nixpkgs.nixlore.dev>
References: <125981@nixpkgs.nixlore.dev> <125981.patch.ef12ba0d0469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125981#discussion_r648203025
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/glmark2/default.nix b/pkgs/tools/graphics/glmark2/default.nix
> @@ -1,23 +1,55 @@
> [...]
> +  version = "2021-02-15";
>  
>    src = fetchFromGitHub {
>      owner = "glmark2";
>      repo = "glmark2";
> -    rev = "7265e8e6c77c4f60302507eca0e18560b1117a86";
> -    sha256 = "076l75rfl6pnp1wgiwlaihy1vg2advg1z8bi0x84kk259kldgvwn";
> +    rev = "4b2bbe803576d48f08367aa5441740f9319c21e7";

```suggestion
    rev = version;
```
