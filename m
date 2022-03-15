From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] treewide: fetchFromGitHub
Date: Tue, 15 Mar 2022 18:36:01 +0000
Message-ID: <164248.rc827298821@nixpkgs.nixlore.dev>
In-Reply-To: <164248.patch.013d4cc072f4@nixpkgs.nixlore.dev>
References: <164248@nixpkgs.nixlore.dev> <164248.patch.013d4cc072f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164248#discussion_r827298821
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/aldor/default.nix b/pkgs/development/compilers/aldor/default.nix
> @@ -1,14 +1,15 @@
> [...]
>    pname = "aldor";
>    version = "1.2.0";
>  
> -  src = fetchgit {
> -    url = "https://github.com/pippijn/aldor";
> -    sha256 = "19v07ffq4r1gjnmg7a8ifgjkwan9a3rwbj0qjz8fycwy221844m6";
> +  src = fetchFromGitHub {
> +    owner = "pippijn";

```suggestion
    owner = "aldorlang";
```
