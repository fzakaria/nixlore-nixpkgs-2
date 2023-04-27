From: "genofire" <genofire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fluffychat: 1.10.0 -> 1.11.0, build from source
Date: Thu, 27 Apr 2023 00:34:51 +0000
Message-ID: <228282.rc1178515960@nixpkgs.nixlore.dev>
In-Reply-To: <228282.patch.0437c92f6e3c@nixpkgs.nixlore.dev>
References: <228282@nixpkgs.nixlore.dev> <228282.patch.0437c92f6e3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228282#discussion_r1178515960
X-GitHub-Login: genofire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/fluffychat/default.nix b/pkgs/applications/networking/instant-messengers/fluffychat/default.nix
> @@ -1,35 +1,24 @@
> [...]
>  , makeDesktopItem
> -, openssl
> -, olm
>  }:
>  
> -let
> +flutter.buildFlutterApplication rec {
>    version = "1.10.0";

v1.11.1 is released:

```suggestion
  version = "1.11.1";
```
