From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libspeedhack: init at 0.1
Date: Sat, 04 Nov 2023 15:04:18 +0000
Message-ID: <202212.rc1382413186@nixpkgs.nixlore.dev>
In-Reply-To: <202212.patch.c69735301a52@nixpkgs.nixlore.dev>
References: <202212@nixpkgs.nixlore.dev> <202212.patch.c69735301a52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202212#discussion_r1382413186
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/libspeedhack/default.nix b/pkgs/tools/misc/libspeedhack/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    cp lib64/* $out/lib/64
> +    cp lib32/* $out/lib/32
> +    substituteInPlace speedhack --replace %OUT% $out
> +    cp speedhack $out/bin
> +  '';
> +
> +  meta = with lib; {
> +    description = " A simple dynamic library to slowdown or speedup games on Linux Resources";

```suggestion
    description = "A simple dynamic library to slowdown or speedup games on Linux Resources";
```
