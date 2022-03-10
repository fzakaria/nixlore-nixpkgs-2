From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ruby: specify RUBY_REVISION
Date: Thu, 10 Mar 2022 12:32:36 +0000
Message-ID: <161801.rc823669937@nixpkgs.nixlore.dev>
In-Reply-To: <161801.rc823598278@nixpkgs.nixlore.dev>
References: <161801@nixpkgs.nixlore.dev> <161801.rc823598278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161801#discussion_r823669937
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/ruby/default.nix b/pkgs/development/interpreters/ruby/default.nix
> @@ -253,6 +260,7 @@ let
>  in {
>    ruby_2_7 = generic {
>      version = rubyVersion "2" "7" "5" "";
> +    revision = "f69aeb83146be640995753667fdd6c6f157527f5";

or better we should have an update script. This will definitely be forgotten especially when using nix-update.
