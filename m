From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] GNOME 3.38
Date: Sun, 20 Sep 2020 16:45:07 +0000
Message-ID: <98316.rc491709492@nixpkgs.nixlore.dev>
In-Reply-To: <98316.patch.d595f39fa550@nixpkgs.nixlore.dev>
References: <98316@nixpkgs.nixlore.dev> <98316.patch.d595f39fa550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98316#discussion_r491709492
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/documentation/gtk-doc/default.nix b/pkgs/development/tools/documentation/gtk-doc/default.nix
> @@ -14,16 +14,18 @@
>  
>  python3.pkgs.buildPythonApplication rec {
>    pname = "gtk-doc";
> -  version = "1.32";
> +  version = "1.32.1";
>  
> +  # TODO: Is this used?

Yes, this is needed whenever we want to use other builder than the default python one (Meson in this case). Or at least it was needed in the past, if PEP 517 was implemented, it might not be necessary any more.
