From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ruby: specify RUBY_REVISION
Date: Thu, 10 Mar 2022 10:58:25 +0000
Message-ID: <161801.rc823598278@nixpkgs.nixlore.dev>
In-Reply-To: <161801.patch.6e859afe3487@nixpkgs.nixlore.dev>
References: <161801@nixpkgs.nixlore.dev> <161801.patch.6e859afe3487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161801#discussion_r823598278
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/ruby/default.nix b/pkgs/development/interpreters/ruby/default.nix
> @@ -253,6 +260,7 @@ let
>  in {
>    ruby_2_7 = generic {
>      version = rubyVersion "2" "7" "5" "";
> +    revision = "f69aeb83146be640995753667fdd6c6f157527f5";

Can you add a comment remembering people to also update this hash when they update the version? Otherwise I can see people forgetting to do this.
