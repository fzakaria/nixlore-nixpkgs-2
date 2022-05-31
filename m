From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] `tdesktop-beta`: init at 3.6.0 & `tdesktop`: fix executable path for shortcuts
Date: Tue, 31 May 2022 07:38:10 +0000
Message-ID: <163705.rc885301953@nixpkgs.nixlore.dev>
In-Reply-To: <163705.patch.7479e7e87741@nixpkgs.nixlore.dev>
References: <163705@nixpkgs.nixlore.dev> <163705.patch.7479e7e87741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163705#discussion_r885301953
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/telegram/tdesktop/generic.nix b/pkgs/applications/networking/instant-messengers/telegram/tdesktop/generic.nix
> @@ -0,0 +1,198 @@
> [...]
> +    libpsl
> +    brotli
> +    microsoft_gsl
> +    rlottie
> +  ];
> +
> +  cmakeFlags = [
> +    "-Ddisable_autoupdate=ON"

```suggestion
    "-DTDESKTOP_DISABLE_AUTOUPDATE=ON"
```
