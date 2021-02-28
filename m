From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sacad: init at 2.3.4
Date: Sun, 28 Feb 2021 10:13:44 +0000
Message-ID: <114618.rc584271809@nixpkgs.nixlore.dev>
In-Reply-To: <114618.patch.38ea3741bc5f@nixpkgs.nixlore.dev>
References: <114618@nixpkgs.nixlore.dev> <114618.patch.38ea3741bc5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114618#discussion_r584271809
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -8372,6 +8372,8 @@ in {
>  
>    web = callPackage ../development/python-modules/web { };
>  
> +  web_cache = callPackage ../development/python-modules/web_cache { };

```suggestion
  web-cache = callPackage ../development/python-modules/web-cache { };
```
