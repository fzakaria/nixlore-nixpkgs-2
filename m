From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aliases: cleanup
Date: Mon, 18 Oct 2021 20:34:42 +0000
Message-ID: <142133.rc731296549@nixpkgs.nixlore.dev>
In-Reply-To: <142133.patch.64b48e6883e8@nixpkgs.nixlore.dev>
References: <142133@nixpkgs.nixlore.dev> <142133.patch.64b48e6883e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142133#discussion_r731296549
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -934,16 +913,15 @@ mapAliases ({
> [...]
>    tex-gyre-termes-math = tex-gyre-math.termes; # added 2018-04-03
>    tftp_hpa = tftp-hpa; # added 2015-04-03
>    timescale-prometheus = promscale; # added 2020-09-29
>    timetable = throw "timetable has been removed, as the upstream project has been abandoned"; # added 2021-09-05
> -  tomcat7 = throw "tomcat7 has been removed from nixpkgs as it has reached end of life."; # added 2022-06-16
> -  tomcat8 = throw "tomcat8 has been removed from nixpkgs as it has reached end of life."; # added 2022-06-16
> +  tomcat7 = throw "tomcat7 has been removed from nixpkgs as it has reached end of life."; # added 2021-06-16
> +  tomcat8 = throw "tomcat8 has been removed from nixpkgs as it has reached end of life."; # added 2021-06-16

Typo, added on a future date.
