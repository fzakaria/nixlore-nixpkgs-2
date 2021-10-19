From: "zakame" <zakame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perl: set 'configurePlatforms = [];' to prepare for default change
Date: Tue, 19 Oct 2021 10:03:54 +0000
Message-ID: <142002.rc731702408@nixpkgs.nixlore.dev>
In-Reply-To: <142002.rc731571079@nixpkgs.nixlore.dev>
References: <142002@nixpkgs.nixlore.dev> <142002.rc731571079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142002#discussion_r731702408
X-GitHub-Login: zakame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/perl/default.nix b/pkgs/development/interpreters/perl/default.nix
> @@ -110,6 +110,9 @@ let
>          sed -i 's,\(libswanted.*\)pthread,\1,g' Configure
>        '';
>  
> +    # Default perl does not support --host= & co.
> +    configurePlatforms = [];

Thanks, that indeed clarifies this! 🙏
