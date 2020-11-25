From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] acpica-tools: 20200430 -> 20200925 (and remove redundant iasl package)
Date: Wed, 25 Nov 2020 22:02:33 +0000
Message-ID: <101821.rc530664800@nixpkgs.nixlore.dev>
In-Reply-To: <101821.rc528596246@nixpkgs.nixlore.dev>
References: <101821@nixpkgs.nixlore.dev> <101821.rc528596246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101821#discussion_r530664800
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -211,6 +211,7 @@ mapAliases ({
>    hicolor_icon_theme = hicolor-icon-theme; # added 2018-02-25
>    htmlTidy = html-tidy;  # added 2014-12-06
>    iana_etc = iana-etc;  # added 2017-03-08
> +  iasl = acpica-tools;  # added 2020-10-27

There are reasons to avoid aliases altogether: Fixing a config with a clearly thrown error has very little cost, while multiple names for the same thing just add unnecessary indirection / confusion. I don't feel that strongly about it either though, and there is plenty of precedent for both options.
