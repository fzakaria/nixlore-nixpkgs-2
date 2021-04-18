From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] eternity-engine: 3.42.02 -> 4.02.00
Date: Sun, 18 Apr 2021 23:23:33 +0000
Message-ID: <119829.rc615471996@nixpkgs.nixlore.dev>
In-Reply-To: <119829.patch.4c02fd540d7c@nixpkgs.nixlore.dev>
References: <119829@nixpkgs.nixlore.dev> <119829.patch.4c02fd540d7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119829#discussion_r615471996
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/eternity-engine/default.nix b/pkgs/games/eternity-engine/default.nix
> @@ -1,29 +1,29 @@
> [...]
> +  postPatch = ''
> +    substituteInPlace ./source/hal/i_directory.cpp \
> +      --replace "/usr/local/share/eternity/base" "$out/share/eternity/base" \
> +      --replace "/usr/share/eternity/base" "$out/share/eternity/base"
>    '';
>  
>    meta = {
>      homepage = "http://doomworld.com/eternity";

```suggestion
    homepage = "https://doomworld.com/eternity";
```
