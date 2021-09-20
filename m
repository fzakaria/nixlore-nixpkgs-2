From: "wahjava" <wahjava@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weechat: 3.2.1 -> 3.3
Date: Mon, 20 Sep 2021 02:00:46 +0000
Message-ID: <138533.rc711842707@nixpkgs.nixlore.dev>
In-Reply-To: <138533.rc711808444@nixpkgs.nixlore.dev>
References: <138533@nixpkgs.nixlore.dev> <138533.rc711808444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138533#discussion_r711842707
X-GitHub-Login: wahjava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/irc/weechat/default.nix b/pkgs/applications/networking/irc/weechat/default.nix
> @@ -28,25 +28,16 @@ let
> [...]
>          url = "https://weechat.org/files/src/weechat-${version}.tar.bz2";
> -        sha256 = "sha256-gtFskJoJLw7cqLao46LRUcZobOtzgwUOiKf7I4OiJAQ=";
> +        sha256 = "sha256-GnSi7uMxiyWSQau75q07NlX1ikaBeWOdrzOf9f0jnBM=";
>        };
>  
> -      patches = [
> -        # weechat 3.2 fails to build on Darwin, but is fixed for the next release:
> -        (fetchpatch {

Pushed. Sigh! didn't realize it's merged. Should I file a new PR, or leave it for next time to be cleaned up ?
