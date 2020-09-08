From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mailhog: 1.0.0 -> 1.0.1
Date: Tue, 08 Sep 2020 21:42:11 +0000
Message-ID: <97445.rc485212254@nixpkgs.nixlore.dev>
In-Reply-To: <97445.patch.d0ec6db7ce11@nixpkgs.nixlore.dev>
References: <97445@nixpkgs.nixlore.dev> <97445.patch.d0ec6db7ce11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97445#discussion_r485212254
X-GitHub-Login: drewrisinger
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

```suggestion
    homepage = "https://github.com/mailhog/MailHog";
    changelog = "https://github.com/mailhog/MailHog/releases/tag/v${version}";
```
