From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add podgrab package and module
Date: Wed, 14 Apr 2021 17:48:40 +0000
Message-ID: <119443.rc613454176@nixpkgs.nixlore.dev>
In-Reply-To: <119443.rc613447336@nixpkgs.nixlore.dev>
References: <119443@nixpkgs.nixlore.dev> <119443.rc613447336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119443#discussion_r613454176
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/misc/podgrab/default.nix b/pkgs/servers/misc/podgrab/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  vendorSha256 = "sha256-xY9xNuJhkWPgtqA/FBVIp7GuWOv+3nrz6l3vaZVLlIE=";
> +
> +  postInstall = ''
> +    mkdir -p $out/share/
> +    ln -s -r "$src/client" "$out/share/"
> +    ln -s -r "$src/webassets" "$out/share/"
> +  '';
> +

Sure. I saw this discussed on some other packages, what does it do exactly? A quick google search did not turn up any docs.
