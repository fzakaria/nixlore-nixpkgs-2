From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iotools: Init at 1.6
Date: Fri, 05 Feb 2021 13:55:31 +0000
Message-ID: <111632.rc570983136@nixpkgs.nixlore.dev>
In-Reply-To: <111632.patch.f639ec7fc8fa@nixpkgs.nixlore.dev>
References: <111632@nixpkgs.nixlore.dev> <111632.patch.f639ec7fc8fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111632#discussion_r570983136
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/iotools/default.nix b/pkgs/tools/misc/iotools/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    rev = "18949fdc4dedb1da3f51ee83a582b112fb9f2c71";
> +    sha256 = "0vymnah44d5bzsjhfmxkcrlrikkp0db22k7a1s8bknz7glk9fldn";
> +  };
> +
> +  makeFlags = [ "DEBUG=0" "STATIC=0" ];
> +
> +  installPhase = ''
> +    install -Dm755 iotools $out/usr/bin/iotools

```suggestion
    install -Dm755 iotools -t $out/bin
```
