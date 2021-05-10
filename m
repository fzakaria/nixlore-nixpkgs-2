From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] earthly: init at 0.5.11
Date: Mon, 10 May 2021 23:38:19 +0000
Message-ID: <121524.rc629749485@nixpkgs.nixlore.dev>
In-Reply-To: <121524.patch.ee6e39fdb81c@nixpkgs.nixlore.dev>
References: <121524@nixpkgs.nixlore.dev> <121524.patch.ee6e39fdb81c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121524#discussion_r629749485
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2374,6 +2374,8 @@ in
>  
>    dyndnsc = callPackage ../applications/networking/dyndns/dyndnsc { };
>  
> +  earthly = callPackage ../development/tools/earthly { };

```suggestion
  earthly = callPackage ../development/tools/earthly { };
```
