From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bacnet-stack: init at 1.0.0
Date: Fri, 04 Sep 2020 20:17:52 +0000
Message-ID: <96872.rc483827807@nixpkgs.nixlore.dev>
In-Reply-To: <96872.patch.c186a9d59f55@nixpkgs.nixlore.dev>
References: <96872@nixpkgs.nixlore.dev> <96872.patch.c186a9d59f55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96872#discussion_r483827807
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/bacnet-stack/default.nix b/pkgs/tools/networking/bacnet-stack/default.nix
> @@ -0,0 +1,29 @@
> +{ stdenv, fetchgit }:
> +
> +stdenv.mkDerivation rec {
> +  name = "bacnet-stack";
> +  version = "2019-04-14";
> +
> +  src = fetchgit {
> +    url = "https://github.com/stargieg/bacnet-stack.git";

Why from stargieg/bacnet-stack?

Seems to me the newest version is https://github.com/bacnet-stack/bacnet-stack
