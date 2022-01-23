From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] h2: 1.4.199 -> 2.1.210
Date: Sun, 23 Jan 2022 04:49:43 +0000
Message-ID: <155436.rc790220696@nixpkgs.nixlore.dev>
In-Reply-To: <155436.rc786341620@nixpkgs.nixlore.dev>
References: <155436@nixpkgs.nixlore.dev> <155436.rc786341620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155436#discussion_r790220696
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/h2/default.nix b/pkgs/servers/h2/default.nix
> @@ -2,13 +2,15 @@
> [...]
>  
> -  version = "1.4.199";
> +  version = "2.1.210";
>  
>    src = fetchzip {
> -    url = "https://h2database.com/h2-2019-03-13.zip";
> -    sha256 = "0pdvbnx7nqfqs7x1zkwz2q34331l55jknpk6arf6dksvnd71hinj";
> +    url = "https://github.com/h2database/h2database/releases/download/version-2.1.210/h2-2022-01-17.zip";

```suggestion
    url = "https://github.com/h2database/h2database/releases/download/version-${version}/h2-2022-01-17.zip";
```
