From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] irssi: 1.2.3 -> 1.4.1
Date: Sun, 19 Jun 2022 00:12:56 +0000
Message-ID: <177772.rc901029342@nixpkgs.nixlore.dev>
In-Reply-To: <177772.patch.e31799b4742e@nixpkgs.nixlore.dev>
References: <177772@nixpkgs.nixlore.dev> <177772.patch.e31799b4742e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177772#discussion_r901029342
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/irc/irssi/default.nix b/pkgs/applications/networking/irc/irssi/default.nix
> @@ -1,40 +1,57 @@
> [...]
>    configureFlags = [
> -    "--with-proxy"
> -    "--with-bot"
> -    "--with-perl=yes"
> -    "--with-otr=yes"
> -    "--enable-true-color"
> +    "-Dwith-proxy=yes"
> +    "-Dwith-bot=yest"

is `yest` a typo?
