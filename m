From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cinny-desktop: init at 2.1.1
Date: Sat, 06 Aug 2022 18:07:06 +0000
Message-ID: <185427.rc939557335@nixpkgs.nixlore.dev>
In-Reply-To: <185427.rc939552672@nixpkgs.nixlore.dev>
References: <185427@nixpkgs.nixlore.dev> <185427.rc939552672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185427#discussion_r939557335
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/cinny-desktop/default.nix b/pkgs/applications/networking/instant-messengers/cinny-desktop/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +, dpkg
> +, fetchurl
> +, autoPatchelfHook
> +, openssl
> +, gnused
> +, webkitgtk
> +, makeWrapper
> +, disableCompositing ? false # https://bugs.webkit.org/show_bug.cgi?id=180739

@SuperSandro2000 could you please share your thoughts on this?
