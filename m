From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {fprintd,libfprint}-tod: init, plus libfprint-2-tod1-goodix: init at 0.0.6
Date: Wed, 25 Nov 2020 19:16:34 +0000
Message-ID: <104915.rc530593702@nixpkgs.nixlore.dev>
In-Reply-To: <104915.patch.65674c24f8d5@nixpkgs.nixlore.dev>
References: <104915@nixpkgs.nixlore.dev> <104915.patch.65674c24f8d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104915#discussion_r530593702
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libfprint-2-tod1-goodix/default.nix b/pkgs/development/libraries/libfprint-2-tod1-goodix/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    cp lib/udev/rules.d/60-libfprint-2-tod1-goodix.rules "$out/usr/lib/udev/rules.d/"
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Goodix driver module for libfprint-2-tod Touch OEM Driver";
> +    homepage = "https://git.launchpad.net/~oem-solutions-engineers/libfprint-2-tod1-goodix/+git/libfprint-2-tod1-goodix/";
> +    license = licenses.unfree;
> +

```suggestion
```
