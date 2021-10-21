From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ruby_2_6, rubyPackages_2_6: drop unused package
Date: Thu, 21 Oct 2021 21:38:32 +0000
Message-ID: <142414.rc734064370@nixpkgs.nixlore.dev>
In-Reply-To: <142414.patch.cd754ea4d0d7@nixpkgs.nixlore.dev>
References: <142414@nixpkgs.nixlore.dev> <142414.patch.cd754ea4d0d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142414#discussion_r734064370
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -802,7 +802,9 @@ mapAliases ({
>    ruby_2_5_0 = throw "ruby_2_5_0 was deprecated on 2018-02-13: use a newer version of ruby";
>    rubyPackages_2_4 = throw "rubyPackages_2_4 was deprecated in 2019-12: use a newer version of rubyPackages instead";
>    ruby_2_5 = throw "ruby_2_5 was deprecated in 2021-02: use a newer version of ruby";
> +  ruby_2_6 = throw "ruby_2_6 was deprecated in 2021-10: use a newer version of ruby";
>    rubyPackages_2_5 = throw "rubyPackages_2_5 was deprecated in 2021-02: use a newer version of rubyPackages instead";
> +  rubyPackages_2_6 = throw "rubyPackages_2_6 was deprecated in 2021-10: use a newer version of rubyPackages instead";

Versioned package sets normally do not get aliases.
