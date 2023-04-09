From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clazy: init at 1.11
Date: Sun, 09 Apr 2023 01:57:37 +0000
Message-ID: <223254.rc1161180085@nixpkgs.nixlore.dev>
In-Reply-To: <223254.patch.40cf55bfff73@nixpkgs.nixlore.dev>
References: <223254@nixpkgs.nixlore.dev> <223254.patch.40cf55bfff73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223254#discussion_r1161180085
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/clazy/default.nix b/pkgs/development/tools/analysis/clazy/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  meta = {
> +    description = "Qt-oriented static code analyzer based on the Clang framework";
> +    homepage = "https://github.com/KDE/clazy";
> +    license = lib.licenses.lgpl2;
> +    maintainers = [ lib.maintainers.cadkin ];
> +    platforms = [ "i686-linux" "x86_64-linux" "aarch64-linux" "armv7l-linux" ];
> +  };
> +

```suggestion
    platforms = platforms.linux;
  };
```
for matters this is just linux
