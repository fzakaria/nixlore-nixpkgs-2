From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ntfy-sh: init at 1.18.1
Date: Wed, 30 Mar 2022 00:12:06 +0000
Message-ID: <166102.rc838005637@nixpkgs.nixlore.dev>
In-Reply-To: <166102.patch.cef54b1248c5@nixpkgs.nixlore.dev>
References: <166102@nixpkgs.nixlore.dev> <166102.patch.cef54b1248c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166102#discussion_r838005637
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8490,6 +8490,8 @@ with pkgs;
>  
>    ntfy = callPackage ../tools/misc/ntfy {};
>  
> +  ntfysh = callPackage ../tools/misc/ntfysh {};

```suggestion
  ntfy-sh = callPackage ../tools/misc/ntfy-sh {};
```
