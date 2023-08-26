From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blackshades: 2.4.9 -> 2.5.1
Date: Sat, 26 Aug 2023 12:50:24 +0000
Message-ID: <251027.rc1306433707@nixpkgs.nixlore.dev>
In-Reply-To: <251027.patch.4863cc0e08dc@nixpkgs.nixlore.dev>
References: <251027@nixpkgs.nixlore.dev> <251027.patch.4863cc0e08dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251027#discussion_r1306433707
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/blackshades/default.nix b/pkgs/games/blackshades/default.nix
> @@ -34,6 +34,8 @@ stdenv.mkDerivation (finalAttrs: {
>    meta = {
>      homepage = "https://sr.ht/~cnx/blackshades";
>      description = "A psychic bodyguard FPS";
> +    changelog = "https://git.sr.ht/~cnx/blackshades/refs/${finalAttrs.version}";
> +    mainProgram = finalAttrs.pname;

```suggestion
    mainProgram = "blackshades";
```
