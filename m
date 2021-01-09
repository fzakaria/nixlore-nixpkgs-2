From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] segger-ozone: init at 3.22a
Date: Sat, 09 Jan 2021 16:53:02 +0000
Message-ID: <108868.rc554447501@nixpkgs.nixlore.dev>
In-Reply-To: <108868.patch.b457c022536b@nixpkgs.nixlore.dev>
References: <108868@nixpkgs.nixlore.dev> <108868.patch.b457c022536b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108868#discussion_r554447501
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/segger-ozone/default.nix b/pkgs/development/tools/misc/segger-ozone/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +      1 Ozone has been tested with the output of the following compilers:
> +      GCC, Clang, ARM, IAR. Output of other compilers may be supported but is
> +      not guaranteed to be.
> +    '';
> +    homepage = "https://www.segger.com/products/development-tools/ozone-j-link-debugger";
> +    license = licenses.unfree;
> +    maintainers = [ maintainers.bmilanov ];
> +    platforms = platforms.all;

```suggestion
    platforms = [ "x86_64-linux" ];
```
