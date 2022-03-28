From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pdns: rename from powerdns
Date: Mon, 28 Mar 2022 16:27:17 +0000
Message-ID: <166104.rc836621518@nixpkgs.nixlore.dev>
In-Reply-To: <166104.patch.0aa98b5a31ed@nixpkgs.nixlore.dev>
References: <166104@nixpkgs.nixlore.dev> <166104.patch.0aa98b5a31ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166104#discussion_r836621518
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -23226,7 +23226,7 @@ with pkgs;
>  
>    semodule-utils = callPackage ../os-specific/linux/semodule-utils { };
>  
> -  powerdns = callPackage ../servers/dns/powerdns {
> +  pdns = callPackage ../servers/dns/pdns {
>      boost = boost172;
>    };

```suggestion
  pdns = callPackage ../servers/dns/pdns { };
```
