From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] treewide: remove some libglade dependents
Date: Wed, 19 Jan 2022 17:52:26 +0000
Message-ID: <155061.rc788001787@nixpkgs.nixlore.dev>
In-Reply-To: <155061.rc787986972@nixpkgs.nixlore.dev>
References: <155061@nixpkgs.nixlore.dev> <155061.rc787986972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155061#discussion_r788001787
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -661,6 +669,7 @@ mapAliases ({
>    nylas-mail-bin = throw "nylas-mail-bin was deprecated on 2019-09-11: abandoned by upstream";
>    oauth2_proxy = oauth2-proxy; # added 2021-04-18
>    opencascade_oce = opencascade; # added 2018-04-25
> +  obconf = throw "obconf has been removed"; # added 2021-01-16

Oh no, muscle memory :see_no_evil: And I consistently did it wrong everywhere
