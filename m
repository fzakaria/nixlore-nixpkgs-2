From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eternal-terminal: 6.0.13 -> 6.1.7
Date: Tue, 27 Apr 2021 10:30:29 +0000
Message-ID: <120801.rc621080314@nixpkgs.nixlore.dev>
In-Reply-To: <120801.patch.715f47fe0641@nixpkgs.nixlore.dev>
References: <120801@nixpkgs.nixlore.dev> <120801.patch.715f47fe0641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120801#discussion_r621080314
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/eternal-terminal/default.nix b/pkgs/tools/networking/eternal-terminal/default.nix
> @@ -3,22 +3,31 @@
> [...]
>      repo = "EternalTerminal";
>      rev = "et-v${version}";
> -    sha256 = "0sb1hypg2276y8c2a5vivrkcxp70swddvhnd9h273if3kv6j879r";
> +    sha256 = "0jpm1ilr1qfz55y4mqp75v4q433qla5jhi1b8nsmx48srs7f0j2q";
>    };
>  
> +
> +  cmakeFlags= [

```suggestion
  };

  cmakeFlags= [
```
