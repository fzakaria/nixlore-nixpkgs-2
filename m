From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] session-desktop: 1.11.0 -> 1.11.3
Date: Wed, 20 Sep 2023 18:06:48 +0000
Message-ID: <254952.rc1332008128@nixpkgs.nixlore.dev>
In-Reply-To: <254952.patch.1c1327af329c@nixpkgs.nixlore.dev>
References: <254952@nixpkgs.nixlore.dev> <254952.patch.1c1327af329c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254952#discussion_r1332008128
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/session-desktop/default.nix b/pkgs/applications/networking/instant-messengers/session-desktop/default.nix
> @@ -8,12 +8,12 @@
> [...]
> -  version = "1.11.0";
> +  version = "1.11.3";
>    pname = "session-desktop";
>  
>    src = fetchurl {
>      url = "https://github.com/oxen-io/session-desktop/releases/download/v${version}/session-desktop-linux-x86_64-${version}.AppImage";
> -    sha256 = "sha256-QartWtp5/OtJqQq5GXRoIQ/ytK9/YCW1ixXTUrnGwqw=";
> +    sha256 = "sha256-HdgW7Ls0h75BXKXGzzf37K9w4bgkfA9eAUEmBrSDT+U=";

```suggestion
    hash = "sha256-HdgW7Ls0h75BXKXGzzf37K9w4bgkfA9eAUEmBrSDT+U=";
```
