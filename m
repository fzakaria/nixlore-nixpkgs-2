From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Lemmy UI: init at 0.12.2
Date: Sat, 11 Sep 2021 11:38:10 +0000
Message-ID: <137186.rc706602430@nixpkgs.nixlore.dev>
In-Reply-To: <137186.patch.33e30169c5d2@nixpkgs.nixlore.dev>
References: <137186@nixpkgs.nixlore.dev> <137186.patch.33e30169c5d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137186#discussion_r706602430
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/lemmy/ui.nix b/pkgs/servers/web-apps/lemmy/ui.nix
> @@ -0,0 +1,82 @@
> [...]
> +      buildInputs = [ libsass pkg-config python3 ];
> +      postInstall = ''
> +        LIBSASS_EXT=auto yarn --offline run build
> +        rm build/config.gypi
> +      '';
> +
> +      dontFixup = true;
> +

```suggestion
      dontFixup = true;
```
Why not fixup?
