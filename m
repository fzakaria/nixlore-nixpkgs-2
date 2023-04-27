From: "genofire" <genofire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fluffychat: 1.2.0 -> 1.8.0
Date: Thu, 27 Apr 2023 00:33:15 +0000
Message-ID: <210287.rc1178515295@nixpkgs.nixlore.dev>
In-Reply-To: <210287.patch.9553b8ddf4e1@nixpkgs.nixlore.dev>
References: <210287@nixpkgs.nixlore.dev> <210287.patch.9553b8ddf4e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210287#discussion_r1178515295
X-GitHub-Login: genofire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/fluffychat/default.nix b/pkgs/applications/networking/instant-messengers/fluffychat/default.nix
> @@ -1,22 +1,28 @@
> [...]
>  , makeDesktopItem
>  }:
>  
> -flutter2.mkFlutterApp rec {
> +flutter.mkFlutterApp rec {
>    pname = "fluffychat";
> -  version = "1.2.0";
> +  version = "1.8.0";

```suggestion
  version = "1.11.1";
```
