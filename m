From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rigsofrods: 0.4.7.0 -> 2021.04
Date: Thu, 12 Aug 2021 09:42:15 +0000
Message-ID: <131564.rc687556019@nixpkgs.nixlore.dev>
In-Reply-To: <131564.patch.f1e32a4cc7a0@nixpkgs.nixlore.dev>
References: <131564@nixpkgs.nixlore.dev> <131564.patch.f1e32a4cc7a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131564#discussion_r687556019
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mysocketw/default.nix b/pkgs/development/libraries/mysocketw/default.nix
> @@ -1,27 +1,23 @@
> [...]
> -  };
> +  version = "3.10.26";
>  
> -  patches = [ ./gcc.patch ];
> +  src = fetchFromGitHub {
> +    owner = "RigsOfRods";
> +    repo = "socketw";
> +    rev = "f2094522b3940fd361ed9799bd0fcf4ba2b84988";

```suggestion
    rev = version;
```
