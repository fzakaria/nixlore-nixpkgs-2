From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_gopass:_1.13.1_=E2=86=92_1.14.0?=
Date: Wed, 16 Mar 2022 18:47:57 +0000
Message-ID: <164460.rc828340406@nixpkgs.nixlore.dev>
In-Reply-To: <164460.patch.314407980e3f@nixpkgs.nixlore.dev>
References: <164460@nixpkgs.nixlore.dev> <164460.patch.314407980e3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164460#discussion_r828340406
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2028,7 +2028,9 @@ with pkgs;
>  
>    go-audit = callPackage ../tools/system/go-audit { };
>  
> -  gopass = callPackage ../tools/security/gopass { };
> +  gopass = callPackage ../tools/security/gopass {
> +    buildGoModule = buildGo118Module;
> +  };

```suggestion
  gopass = callPackage ../tools/security/gopass {  };
```
