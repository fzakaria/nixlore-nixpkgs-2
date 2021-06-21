From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gemrb: 0.8.7 -> 0.9.0
Date: Mon, 21 Jun 2021 10:10:18 +0000
Message-ID: <127631.rc655248013@nixpkgs.nixlore.dev>
In-Reply-To: <127631.patch.3265a683afa2@nixpkgs.nixlore.dev>
References: <127631@nixpkgs.nixlore.dev> <127631.patch.3265a683afa2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127631#discussion_r655248013
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/gemrb/default.nix b/pkgs/games/gemrb/default.nix
> @@ -1,43 +1,82 @@
> [...]
> +    done
> +    install -Dm444 ../artwork/gemrb-logo.png $out/share/icons/gemrb.png
> +  '';
> +
>    meta = with lib; {
> -    description = "A reimplementation of the Infinity Engine, used by games such as Baldur's Gate";
> +    description =
> +      "A reimplementation of the Infinity Engine, used by games such as Baldur's Gate";

```suggestion
    description = "A reimplementation of the Infinity Engine, used by games such as Baldur's Gate";
```
