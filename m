From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Move TODO aliases to aliases.nix
Date: Sun, 04 Apr 2021 09:47:17 +0000
Message-ID: <116335.rc606776471@nixpkgs.nixlore.dev>
In-Reply-To: <116335.rc593946146@nixpkgs.nixlore.dev>
References: <116335@nixpkgs.nixlore.dev> <116335.rc593946146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116335#discussion_r606776471
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -803,11 +809,13 @@ mapAliases ({
> [...]
>    xv = xxv; # added 2020-02-22
> +  yacc = bison; # moved from top-level 2021-03-14
>    youtubeDL = youtube-dl;  # added 2014-10-26
>    ytop = throw "ytop has been abandoned by upstream. Consider switching to bottom instead";
>    yubikey-neo-manager = throw "yubikey-neo-manager has been removed because it was broken. Use yubikey-manager-qt instead."; # added 2021-03-08
>    yuzu = yuzu-mainline; # added 2021-01-25
>    zdfmediathk = mediathekview; # added 2019-01-19
> +

Alright, a better suggestion: Make one PR per alias. 237 changed files is too much to review.
