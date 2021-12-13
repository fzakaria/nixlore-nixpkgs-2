From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform: 1.0.11 -> 1.1.0
Date: Mon, 13 Dec 2021 15:11:59 +0000
Message-ID: <149720.rc767847753@nixpkgs.nixlore.dev>
In-Reply-To: <149720.rc767278140@nixpkgs.nixlore.dev>
References: <149720@nixpkgs.nixlore.dev> <149720.rc767278140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149720#discussion_r767847753
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -930,6 +930,7 @@ mapAliases ({
>    telnet = inetutils; # added 2018-05-15
>    terminus = throw "terminus has been removed, it was unmaintained in nixpkgs"; # added 2021-08-21
>    terraform_1_0_0 = terraform_1_0; # added 2021-06-15
> +  terraform_1_0 = terraform_1; # added 2021-12-08

Sorry for the delay, I've updated the aliases PTAL
