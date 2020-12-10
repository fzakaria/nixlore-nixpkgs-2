From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _1password-gui: 0.9.6 -> 0.9.7
Date: Thu, 10 Dec 2020 00:14:23 +0000
Message-ID: <106426.rc539745424@nixpkgs.nixlore.dev>
In-Reply-To: <106426.patch.2fcac5f9faee@nixpkgs.nixlore.dev>
References: <106426@nixpkgs.nixlore.dev> <106426.patch.2fcac5f9faee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106426#discussion_r539745424
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/1password-gui/default.nix b/pkgs/tools/security/1password-gui/default.nix
> @@ -8,11 +8,11 @@
> [...]
>    pname = "1password";
> -  version = "0.9.6";
> +  version = "0.9.7";
>  
>    src = fetchurl {
>      url = "https://onepassword.s3.amazonaws.com/linux/appimage/${pname}-${version}.AppImage";
> -    sha256 = "0464a5d39g20hif3dz3qr78dqb0cmxbazy0q48j9gkawhxm30c1h";
> +    hash = "sha256-JaYFJL24Pgwh5CrsKjJPL8u0fx1x0beFTK+EGNT1iqA=";

```suggestion
    sha256 = "JaYFJL24Pgwh5CrsKjJPL8u0fx1x0beFTK+EGNT1iqA=";
```
