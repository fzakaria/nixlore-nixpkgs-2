From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xd: init at 0.4.0
Date: Mon, 10 May 2021 16:43:08 +0000
Message-ID: <122454.rc629512541@nixpkgs.nixlore.dev>
In-Reply-To: <122454.patch.315d08295249@nixpkgs.nixlore.dev>
References: <122454@nixpkgs.nixlore.dev> <122454.patch.315d08295249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122454#discussion_r629512541
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/xd/default.nix b/pkgs/applications/networking/p2p/xd/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  postInstall = ''
> +    ln -s $out/bin/XD $out/bin/XD-CLI
> +  '';
> +
> +  meta = with lib; {
> +    description = ''
> +      i2p bittorrent client
> +    '';

```suggestion
    description = "i2p bittorrent client";
```
