From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fluffychat: 1.10.0 -> 1.11.0, build from source
Date: Sat, 29 Apr 2023 09:53:29 +0000
Message-ID: <228282.rc1181033744@nixpkgs.nixlore.dev>
In-Reply-To: <228282.rc1178515960@nixpkgs.nixlore.dev>
References: <228282@nixpkgs.nixlore.dev> <228282.rc1178515960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228282#discussion_r1181033744
X-GitHub-Login: hacker1024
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

1.11.1 is not yet released, but 1.11.0 is. I have upgraded to that.
