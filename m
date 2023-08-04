From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] minosoft: init at 7ba4569
Date: Fri, 04 Aug 2023 19:35:48 +0000
Message-ID: <244566.rc1284784508@nixpkgs.nixlore.dev>
In-Reply-To: <244566.patch.e6147e1d7bb0@nixpkgs.nixlore.dev>
References: <244566@nixpkgs.nixlore.dev> <244566.patch.e6147e1d7bb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244566#discussion_r1284784508
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/minosoft/default.nix b/pkgs/games/minosoft/default.nix
> @@ -0,0 +1,101 @@
> [...]
> +
> +    install -Dm644 doc/img/Minosoft_logo.png \
> +      $out/share/pixmaps/minosoft.png
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {

```suggestion
  meta = {
```
