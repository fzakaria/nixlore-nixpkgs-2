From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nextcloud21: init at 21.0.0, set as default version
Date: Wed, 24 Feb 2021 22:25:02 +0000
Message-ID: <113958.rc582349323@nixpkgs.nixlore.dev>
In-Reply-To: <113958.patch.b1ef946de6c4@nixpkgs.nixlore.dev>
References: <113958@nixpkgs.nixlore.dev> <113958.patch.b1ef946de6c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113958#discussion_r582349323
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nextcloud/default.nix b/pkgs/servers/nextcloud/default.nix
> @@ -31,24 +31,19 @@ let
> [...]
>  
> -  nextcloud18 = generic {
> -    version = "18.0.10";
> -    sha256 = "0kv9mdn36shr98kh27969b8xs7pgczbyjklrfskxy9mph7bbzir6";
> -    eol = true;
> -  };
> -
> +  # FIXME(@Ma27) remove on 2021-06

We might want to remove this earlier, as in before the 21.05 branch-off, because it will go EOL soon after.
