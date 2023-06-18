From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gforth: 0.7.9_20220127 -> 0.7.9_20230518
Date: Sun, 18 Jun 2023 17:11:32 +0000
Message-ID: <237976.rc1233342297@nixpkgs.nixlore.dev>
In-Reply-To: <237976.patch.98479f2656d5@nixpkgs.nixlore.dev>
References: <237976@nixpkgs.nixlore.dev> <237976.patch.98479f2656d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237976#discussion_r1233342297
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gforth/default.nix b/pkgs/development/compilers/gforth/default.nix
> @@ -9,13 +9,13 @@ let
> [...]
> +  version = "0.7.9_20230518";
>  
>    src = fetchFromGitHub {
>      owner = "forthy42";
>      repo = "gforth";
>      rev = version;
> -    sha256 = "sha256-3+ObHhsPvW44UFiN0GWOhwo7aiqhjwxNY8hw2Wv4MK0=";
> +    sha256 = "sha256-rXtmmENBt9RMdLPq8GDyndh4+CYnCmz6NYpe3kH5OwU=";

```suggestion
    hash = "sha256-rXtmmENBt9RMdLPq8GDyndh4+CYnCmz6NYpe3kH5OwU=";
```
