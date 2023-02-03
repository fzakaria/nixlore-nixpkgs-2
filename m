From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agda: 2.6.2.2 -> 2.6.3
Date: Fri, 03 Feb 2023 14:50:30 +0000
Message-ID: <213896.rc1095886644@nixpkgs.nixlore.dev>
In-Reply-To: <213896.patch.84bde7965476@nixpkgs.nixlore.dev>
References: <213896@nixpkgs.nixlore.dev> <213896.patch.84bde7965476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213896#discussion_r1095886644
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/agda/agda-prelude/default.nix b/pkgs/development/libraries/agda/agda-prelude/default.nix
> @@ -1,14 +1,14 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "UlfNorell";
>      repo = "agda-prelude";
> -    rev = version;
> -    sha256 = "0j2nip5fbn61fpkm3qz4dlazl4mzdv7qlgw9zm15bkcvaila0h14";
> +    rev = "3d143d6d0a3f75966602480665623e87233ff93e";
> +    sha256 = "sha256-ILhXDq788vrceMp5mCiQUMrJxeLPtS4yGtvMHMYxzg8=";

```suggestion
    hash = "sha256-ILhXDq788vrceMp5mCiQUMrJxeLPtS4yGtvMHMYxzg8=";
```
