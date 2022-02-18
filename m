From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wallabag: 2.4.2 -> 2.4.3
Date: Fri, 18 Feb 2022 18:56:33 +0000
Message-ID: <160507.rc810264749@nixpkgs.nixlore.dev>
In-Reply-To: <160507.rc810172024@nixpkgs.nixlore.dev>
References: <160507@nixpkgs.nixlore.dev> <160507.rc810172024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160507#discussion_r810264749
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/wallabag/default.nix b/pkgs/servers/web-apps/wallabag/default.nix
> @@ -1,41 +1,50 @@
> [...]
> +
> +let
>    pname = "wallabag";
> -  version = "2.4.2";
> -
> -  # remember to rm -r var/cache/* after a rebuild or unexpected errors will occur
> +  version = "2.4.3";
> +in

This would be a prime use case for #119942, but it isn't merged yet.
