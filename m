From: "brandonweeks" <brandonweeks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whirlpool-gui: remove
Date: Fri, 11 Feb 2022 09:49:45 +0000
Message-ID: <158581.rc804496101@nixpkgs.nixlore.dev>
In-Reply-To: <158581.rc803624774@nixpkgs.nixlore.dev>
References: <158581@nixpkgs.nixlore.dev> <158581.rc803624774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158581#discussion_r804496101
X-GitHub-Login: brandonweeks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -240,10 +240,12 @@ mapAliases ({
>    ec2_api_tools = ec2-api-tools; # added 2021-10-08
>    elasticmq = throw "elasticmq has been removed in favour of elasticmq-server-bin"; # added 2021-01-17
>    elasticsearch7-oss = throw "elasticsearch7-oss has been removed, as the distribution is no longer provided by upstream. https://github.com/NixOS/nixpkgs/pull/114456"; # added 2021-06-09
> -  electron_3 = throw "electron_3 has been removed in favor of newer versions"; # added 2021-01-06
> -  electron_4 = throw "electron_4 has been removed in favor of newer versions"; # added 2021-01-06
> -  electron_5 = throw "electron_5 has been removed in favor of newer versions"; # added 2021-01-06
> -  electron_6 = throw "electron_6 has been removed in favor of newer versions"; # added 2021-01-06
> +  electron_3 = throw "electron_3 has been removed in favor of newer versions"; # added 2022-01-06

Fixing my own typo from 6730766. 2020 to 2022 has just blended together.
