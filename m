From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] irssi: 1.2.3 -> 1.4.1
Date: Mon, 04 Jul 2022 18:56:54 +0000
Message-ID: <177772.rc913230627@nixpkgs.nixlore.dev>
In-Reply-To: <177772.rc901029342@nixpkgs.nixlore.dev>
References: <177772@nixpkgs.nixlore.dev> <177772.rc901029342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177772#discussion_r913230627
X-GitHub-Login: fabaff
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

It's, thanks for the feedback.
