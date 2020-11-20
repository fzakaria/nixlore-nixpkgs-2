From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eclipses: 2020-06 -> 2020-09
Date: Fri, 20 Nov 2020 00:12:48 +0000
Message-ID: <104317.rc527287880@nixpkgs.nixlore.dev>
In-Reply-To: <104317.rc527261646@nixpkgs.nixlore.dev>
References: <104317@nixpkgs.nixlore.dev> <104317.rc527261646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104317#discussion_r527287880
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/eclipse/default.nix b/pkgs/applications/editors/eclipse/default.nix
> @@ -10,13 +10,16 @@ assert stdenv ? glibc;
>  
>  # https://download.eclipse.org/eclipse/downloads/ is the main place to
>  # find the downloads needed for new versions
> +#
> +# to test:
> +# $ for e in cpp modeling platform sdk java committers; do nix build -f default.nix pkgs.eclipses.${e} -o eclipses.${e}; done

Um ... it was right in my `.bash_history`?  Thanks!  :facepalm:
