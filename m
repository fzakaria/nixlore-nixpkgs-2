From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] husky: init at 8.0.3
Date: Sat, 06 May 2023 22:18:33 +0000
Message-ID: <230346.rc1186752766@nixpkgs.nixlore.dev>
In-Reply-To: <230346.patch.c083a76b4b84@nixpkgs.nixlore.dev>
References: <230346@nixpkgs.nixlore.dev> <230346.patch.c083a76b4b84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230346#discussion_r1186752766
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -31010,6 +31010,8 @@ with pkgs;
>  
>    hushboard = python3.pkgs.callPackage ../applications/audio/hushboard { };
>  
> +  husky = callPackage ../tools/misc/husky { };

```suggestion
  husky = callPackage ../development/tools/misc/husky { };
```

This would be a better place.
