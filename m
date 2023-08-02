From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] nwg-look: init at v0.2.4
Date: Wed, 02 Aug 2023 16:47:45 +0000
Message-ID: <246601.rc1282179039@nixpkgs.nixlore.dev>
In-Reply-To: <246601.r1559453104@nixpkgs.nixlore.dev>
References: <246601@nixpkgs.nixlore.dev> <246601.r1559453104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246601#discussion_r1282179039
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/nwg-look/default.nix b/pkgs/applications/misc/nwg-look/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +    mkdir -p $out/share/applications
> +    mkdir -p $out/share/pixmaps
> +    cp stuff/main.glade $out/share/nwg-look/
> +    cp langs/* $out/share/nwg-look/langs
> +    cp stuff/nwg-look.desktop $out/share/applications
> +    cp stuff/nwg-look.svg $out/share/pixmaps
> +  '';
> +  meta = with lib; {

```suggestion
  '';

  meta = with lib; {
```
