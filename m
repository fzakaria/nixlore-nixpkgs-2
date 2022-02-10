From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gogoclient: drop
Date: Thu, 10 Feb 2022 13:23:06 +0000
Message-ID: <157060.rc803669161@nixpkgs.nixlore.dev>
In-Reply-To: <157060.rc803291974@nixpkgs.nixlore.dev>
References: <157060@nixpkgs.nixlore.dev> <157060.rc803291974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157060#discussion_r803669161
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -367,9 +367,11 @@ mapAliases ({
>    gnupg20 = throw "gnupg20 has been removed from nixpkgs as upstream dropped support on 2017-12-31";# added 2020-07-12
>    gnuvd = throw "gnuvd was removed because the backend service is missing"; # added 2020-01-14
>    gmock = gtest; # moved from top-level 2021-03-14
> +  go_1_12 = throw "go_1_12 has been removed"; # added 2020-04-26

Ah, yes. Probably screwed that up during cherry-pick and rebase, somehow.
Sorry for not checking again properly.
