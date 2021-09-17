From: "L-as" <L-as@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alliance: 5.1.1 -> unstable-2020-12-04
Date: Fri, 17 Sep 2021 15:12:42 +0000
Message-ID: <136637.rc711142423@nixpkgs.nixlore.dev>
In-Reply-To: <136637.rc711004282@nixpkgs.nixlore.dev>
References: <136637@nixpkgs.nixlore.dev> <136637.rc711004282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136637#discussion_r711142423
X-GitHub-Login: L-as
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/alliance/default.nix b/pkgs/applications/science/electronics/alliance/default.nix
> @@ -1,74 +1,46 @@
> [...]
> -      --replace "$newdirs documentation" "$newdirs" \
> -      --replace documentation Solaris
> -
> -    substituteInPlace sea/src/DEF_grammar_lex.l \
> -      --replace "ifndef FLEX_BETA" "if (YY_FLEX_MAJOR_VERSION <= 2) && (YY_FLEX_MINOR_VERSION < 6)"
> -    ./autostuff
> -  '';
> +      --replace "$newdirs documentation" "$newdirs"

I couldn't use the latest commit anyway, it had some odd linking error I couldn't figure out, and considering that the commit's purpose was only to fix a linking error the author had, I just used the second latest commit.
