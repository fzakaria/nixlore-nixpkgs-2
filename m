From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] treewide: fetchFromGitHub
Date: Tue, 15 Mar 2022 18:42:00 +0000
Message-ID: <164248.rc827303597@nixpkgs.nixlore.dev>
In-Reply-To: <164248.patch.aaa85855ca3e@nixpkgs.nixlore.dev>
References: <164248@nixpkgs.nixlore.dev> <164248.patch.aaa85855ca3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164248#discussion_r827303597
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/embedded/bossa/default.nix b/pkgs/development/embedded/bossa/default.nix
> @@ -17,10 +17,11 @@ stdenv.mkDerivation {
> [...]
>    version = "1.8";
>  
> -  src = fetchgit {
> -    url = "https://github.com/shumatech/BOSSA";
> +  src = fetchFromGitHub {
> +    owner = "shumatech";
> +    repo = "BOSSA";
>      rev = "3be622ca0aa6214a2fc51c1ec682c4a58a423d62";

```suggestion
    rev = version;
```
