From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.kivy: init at 2.0.0
Date: Mon, 23 Nov 2020 20:19:26 +0000
Message-ID: <104694.rc528971974@nixpkgs.nixlore.dev>
In-Reply-To: <104694.patch.4d27c0ebf7ae@nixpkgs.nixlore.dev>
References: <104694@nixpkgs.nixlore.dev> <104694.patch.4d27c0ebf7ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104694#discussion_r528971974
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kivy/default.nix b/pkgs/development/python-modules/kivy/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +
> +  postPatch = ''
> +    substituteInPlace kivy/lib/mtdev.py \
> +      --replace "LoadLibrary('libmtdev.so.1')" "LoadLibrary('${mtdev}/lib/libmtdev.so.1')"
> +  '';
> +
> +  meta = with lib; {
> +    description = "A software library for rapid development of hardware-accelerated multitouch applications.";

```suggestion
    description = "Library for rapid development of hardware-accelerated multitouch applications";
```
