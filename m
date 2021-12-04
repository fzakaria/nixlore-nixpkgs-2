From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ascii-image-converter: init at 1.11.0
Date: Sat, 04 Dec 2021 22:39:08 +0000
Message-ID: <142643.rc762473728@nixpkgs.nixlore.dev>
In-Reply-To: <142643.patch.97fe3d9aa36d@nixpkgs.nixlore.dev>
References: <142643@nixpkgs.nixlore.dev> <142643.patch.97fe3d9aa36d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142643#discussion_r762473728
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/ascii-image-converter/default.nix b/pkgs/applications/graphics/ascii-image-converter/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  vendorSha256 = "JKrBMhzBL1+jlMPudynjOc/ekFiUVaxltyLr4V8QZbg=";
> +
> +  meta = with lib; {
> +    description = "Convert images into ASCII art on the console";
> +    homepage = "https://github.com/TheZoraiz/ascii-image-converter#readme";
> +    license = licenses.asl20;
> +    maintainers = [ maintainers.danth ];
> +    platforms = platforms.all;

```suggestion
```
Set by buildGoModule
