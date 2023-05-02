From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vpuppr: init at 0.9.0
Date: Tue, 02 May 2023 02:46:57 +0000
Message-ID: <229281.rc1182035507@nixpkgs.nixlore.dev>
In-Reply-To: <229281.patch.5be920fe55b9@nixpkgs.nixlore.dev>
References: <229281@nixpkgs.nixlore.dev> <229281.patch.5be920fe55b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229281#discussion_r1182035507
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/vpuppr/default.nix b/pkgs/applications/graphics/vpuppr/default.nix
> @@ -0,0 +1,104 @@
> [...]
> +
> +    # Create a symlink to the binary
> +    mkdir -p $out/bin
> +    ln -s $out/share/vpuppr/vpuppr.x86_64 $out/bin/vpuppr
> +
> +    mkdir -p $out/share/icons
> +    cp ${icon} $out/share/icons/vpuppr_icon.png
> +  '';

```suggestion

  runHook postInstall
  '';
```
