From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mar1d: 0.2.0 -> 0.3.0
Date: Tue, 20 Apr 2021 21:53:45 +0000
Message-ID: <119979.rc617058579@nixpkgs.nixlore.dev>
In-Reply-To: <119979.patch.f0975780a72c@nixpkgs.nixlore.dev>
References: <119979@nixpkgs.nixlore.dev> <119979.patch.f0975780a72c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119979#discussion_r617058579
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/mar1d/default.nix b/pkgs/games/mar1d/default.nix
> @@ -62,9 +39,9 @@ stdenv.mkDerivation rec {
> [...]
>        You must view the world as mario does, as a one dimensional line.
>      '';
> -    homepage = "https://github.com/olynch/fp_mario";
> +    homepage = "https://mar1d.com";
>      license = licenses.agpl3;
>      maintainers = with maintainers; [ taeer ];
> -    platforms = platforms.linux;
> +    platforms = platforms.linux ++ platforms.unix;

```suggestion
    platforms = platforms.unix;
```
