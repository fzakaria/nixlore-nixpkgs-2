From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fst: init at 0.4.5
Date: Fri, 05 Mar 2021 22:54:58 +0000
Message-ID: <115214.rc588771101@nixpkgs.nixlore.dev>
In-Reply-To: <115214.patch.d68716252545@nixpkgs.nixlore.dev>
References: <115214@nixpkgs.nixlore.dev> <115214.patch.d68716252545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115214#discussion_r588771101
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2337,6 +2337,8 @@ in
>  
>    fsmon = callPackage ../tools/misc/fsmon { };
>  
> +  fst = callPackage ../tools/text/fst {};

```suggestion
  fst = callPackage ../tools/text/fst { };
```
