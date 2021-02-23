From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] io: 2015.11.11 -> 2017.09.06
Date: Tue, 23 Feb 2021 22:49:23 +0000
Message-ID: <114168.rc581446891@nixpkgs.nixlore.dev>
In-Reply-To: <114168.patch.96876f1e9abe@nixpkgs.nixlore.dev>
References: <114168@nixpkgs.nixlore.dev> <114168.patch.96876f1e9abe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114168#discussion_r581446891
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/io/default.nix b/pkgs/development/interpreters/io/default.nix
> @@ -5,12 +5,12 @@
>  }:
>  
>  stdenv.mkDerivation {
> -  name = "io-2015.11.11";
> +  name = "io-2017.09.06";

```suggestion
  pname = "io";
  version = "2017.09.06";
```
