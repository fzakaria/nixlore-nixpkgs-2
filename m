From: "invokes-su" <invokes-su@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kcat(previously kafkacat): 1.6.0 -> 1.7.0
Date: Fri, 08 Oct 2021 03:25:36 +0000
Message-ID: <140829.rc724673276@nixpkgs.nixlore.dev>
In-Reply-To: <140829.rc724496668@nixpkgs.nixlore.dev>
References: <140829@nixpkgs.nixlore.dev> <140829.rc724496668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140829#discussion_r724673276
X-GitHub-Login: invokes-su
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -373,6 +373,7 @@ mapAliases ({
>    jikes = throw "jikes was deprecated on 2019-10-07: abandoned by upstream";
>    joseki = apache-jena-fuseki; # added 2016-02-28
>    json_glib = json-glib; # added 2018-02-25
> +  kafkacat = throw "kafkacat was renamed to kcat"; # added 2021-10-07

Thanks. Amended.
