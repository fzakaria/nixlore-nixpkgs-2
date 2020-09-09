From: "jojosch" <jojosch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mailhog: 1.0.0 -> 1.0.1
Date: Wed, 09 Sep 2020 06:22:52 +0000
Message-ID: <97445.rc485365167@nixpkgs.nixlore.dev>
In-Reply-To: <97445.rc485212254@nixpkgs.nixlore.dev>
References: <97445@nixpkgs.nixlore.dev> <97445.rc485212254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97445#discussion_r485365167
X-GitHub-Login: jojosch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/mailhog/default.nix b/pkgs/servers/mail/mailhog/default.nix
> @@ -11,15 +11,13 @@ buildGoPackage rec {
> [...]
> +    sha256 = "124216850572r1h0ii7ad6jd1cd5czcvkz7k2jzvjb4pv2kl8p3y";
>    };
>  
> -  goDeps = ./deps.nix;
> -
>    meta = with stdenv.lib; {
>      description = "Web and API based SMTP testing";
>      homepage = "https://github.com/mailhog/MailHog";

added the changelog entry
