From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cro-mag-rally: init at 3.0.0
Date: Sun, 03 Jul 2022 13:21:37 +0000
Message-ID: <179978.rc912486848@nixpkgs.nixlore.dev>
In-Reply-To: <179978.r1026854449@nixpkgs.nixlore.dev>
References: <179978@nixpkgs.nixlore.dev> <179978.r1026854449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179978#discussion_r912486848
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/cro-mag-rally/default.nix b/pkgs/games/cro-mag-rally/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "A port of Cro-Mag Rally, a 2000 Macintosh game by Pangea Software, for modern operating systems";
> +    homepage = "https://github.com/jorio/CroMagRally";
> +    license = with licenses; [
> +      cc-by-sa-40
> +    ];

```suggestion
    license = licenses.cc-by-sa-40;
```
