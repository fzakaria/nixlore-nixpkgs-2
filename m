From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] somebar: init at 1.0.0
Date: Fri, 29 Jul 2022 20:40:14 +0000
Message-ID: <183164.rc933602885@nixpkgs.nixlore.dev>
In-Reply-To: <183164.patch.0c97f8432c80@nixpkgs.nixlore.dev>
References: <183164@nixpkgs.nixlore.dev> <183164.patch.0c97f8432c80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183164#discussion_r933602885
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10852,6 +10852,8 @@ with pkgs;
>  
>    sourceHighlight = callPackage ../tools/text/source-highlight { };
>  
> +  somebar = callPackage ../applications/misc/somebar {};

```suggestion
  somebar = callPackage ../applications/misc/somebar { };
```
