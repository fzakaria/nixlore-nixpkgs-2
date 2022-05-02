From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pantum-driver: init at 1.1.84
Date: Mon, 02 May 2022 14:07:45 +0000
Message-ID: <158132.rc862877160@nixpkgs.nixlore.dev>
In-Reply-To: <158132.patch.129a6899a000@nixpkgs.nixlore.dev>
References: <158132@nixpkgs.nixlore.dev> <158132.patch.129a6899a000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158132#discussion_r862877160
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/pantum-driver/default.nix b/pkgs/misc/drivers/pantum-driver/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    cp -r opt/pantum/* $out/
> +    ln -s $out/lib/libqpdf.so* $out/lib/libqpdf.so
> +    ln -s $out/lib/libqpdf.so $out/lib/libqpdf.so.21
> +  '');
> +
> +  meta = {
> +    description = "Pantum universal driver";
> +    homepage = "http://global.pantum.com/";

```suggestion
    homepage = "https://global.pantum.com/";
```
