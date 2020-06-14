From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add vend support to go-modules
Date: Sun, 14 Jun 2020 10:18:27 +0000
Message-ID: <89453.rc439814007@nixpkgs.nixlore.dev>
In-Reply-To: <89453.rc439187709@nixpkgs.nixlore.dev>
References: <89453@nixpkgs.nixlore.dev> <89453.rc439187709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89453#discussion_r439814007
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/vend/default.nix b/pkgs/development/tools/vend/default.nix
> @@ -0,0 +1,22 @@
> +{ stdenv, buildGoModule, fetchFromGitHub }:
> +
> +buildGoModule {
> +  pname = "vend";
> +  version = "unstable-2020-06-04";
> +
> +  # A permanent fork from master is maintained to avoid non deterministic go tidy

I don't mind if we had our own fork so we can make sure it does not break anything in nixpkgs.
