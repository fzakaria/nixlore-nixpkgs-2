From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openjpeg: fix cmake files
Date: Fri, 23 Sep 2022 19:53:28 +0000
Message-ID: <192644.rc979021400@nixpkgs.nixlore.dev>
In-Reply-To: <192644.patch.02c85e57b96e@nixpkgs.nixlore.dev>
References: <192644@nixpkgs.nixlore.dev> <192644.patch.02c85e57b96e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192644#discussion_r979021400
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openjpeg/default.nix b/pkgs/development/libraries/openjpeg/default.nix
> @@ -24,6 +25,19 @@ stdenv.mkDerivation rec {
>  
>    outputs = [ "out" "dev" ];
>  
> +  patches = [
> +    # modernise cmake files, also fixes them for mutliple outputs

```suggestion
    # modernise cmake files, also fixes them for multiple outputs
```
