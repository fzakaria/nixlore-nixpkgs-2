From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weechatScripts.multiline: init at 0.6.3
Date: Thu, 04 Feb 2021 14:47:01 +0000
Message-ID: <111914.rc570280713@nixpkgs.nixlore.dev>
In-Reply-To: <111914.rc570272671@nixpkgs.nixlore.dev>
References: <111914@nixpkgs.nixlore.dev> <111914.rc570272671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111914#discussion_r570280713
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/irc/weechat/scripts/multiline/default.nix b/pkgs/applications/networking/irc/weechat/scripts/multiline/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  src = fetchurl {
> +    url = "https://raw.githubusercontent.com/weechat/scripts/945315bed4bc2beaf1e47f9b946ffe8f638f77fe/perl/multiline.pl";
> +    sha256 = "1smialb21ny7brhij4sbw46xvsmrdv6ig2da0ip63ga2afngwsy4";
> +  };
> +
> +  dontUnpack = true;
> +  prePatch = "cp $src multiline.pl";

Just out of curiosity, since when should single commands be within a multi-line string?
