From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conky: 1.18.0 -> 1.19.2
Date: Wed, 12 Jul 2023 10:35:56 +0000
Message-ID: <243041.rc1260974737@nixpkgs.nixlore.dev>
In-Reply-To: <243041.patch.5dfbc782c174@nixpkgs.nixlore.dev>
References: <243041@nixpkgs.nixlore.dev> <243041.patch.5dfbc782c174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243041#discussion_r1260974737
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/conky/default.nix b/pkgs/os-specific/linux/conky/default.nix
> @@ -139,7 +138,7 @@ stdenv.mkDerivation rec {
>    doCheck = true;
>  
>    meta = with lib; {
> -    homepage = "https://conky.sourceforge.net/";
> +    homepage = "https://github.com/brndnmtthws/conky";

```suggestion
    homepage = "https://conky.cc";
```
