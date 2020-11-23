From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] acpica-tools: 20200430 -> 20200925 (and remove redundant iasl package)
Date: Mon, 23 Nov 2020 10:20:30 +0000
Message-ID: <101821.rc528597794@nixpkgs.nixlore.dev>
In-Reply-To: <101821.rc528596246@nixpkgs.nixlore.dev>
References: <101821@nixpkgs.nixlore.dev> <101821.rc528596246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101821#discussion_r528597794
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -211,6 +211,7 @@ mapAliases ({
>    hicolor_icon_theme = hicolor-icon-theme; # added 2018-02-25
>    htmlTidy = html-tidy;  # added 2014-12-06
>    iana_etc = iana-etc;  # added 2017-03-08
> +  iasl = acpica-tools;  # added 2020-10-27

Is there any documentation / guidance on when to use either of the two options (alias vs. error)? Intuitively I went with the alias solution since it's a drop-in replacement (acpica-tools is a superset of iasl) and we don't know how many references there are in users' configurations.
