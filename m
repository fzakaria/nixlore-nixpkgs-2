From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ruby: specify RUBY_REVISION
Date: Wed, 09 Mar 2022 17:05:51 +0000
Message-ID: <161801.rc822883301@nixpkgs.nixlore.dev>
In-Reply-To: <161801.patch.6e859afe3487@nixpkgs.nixlore.dev>
References: <161801@nixpkgs.nixlore.dev> <161801.patch.6e859afe3487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161801#discussion_r822883301
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/ruby/default.nix b/pkgs/development/interpreters/ruby/default.nix
> @@ -17,7 +17,7 @@ let
>    # Contains the ruby version heuristics
>    rubyVersion = import ./ruby-version.nix { inherit lib; };
>  
> -  generic = { version, sha256 }: let
> +  generic = { version, revision, sha256 }: let

Could we fallback to the older behavior if `revision` is not set 🤔 ?
