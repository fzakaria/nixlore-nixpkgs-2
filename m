From: "hrhino" <hrhino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] align: init at 1.1.3
Date: Fri, 24 Sep 2021 12:10:46 +0000
Message-ID: <137893.rc715558429@nixpkgs.nixlore.dev>
In-Reply-To: <137893.rc715557681@nixpkgs.nixlore.dev>
References: <137893@nixpkgs.nixlore.dev> <137893.rc715557681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137893#discussion_r715558429
X-GitHub-Login: hrhino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/align/default.nix b/pkgs/tools/text/align/default.nix
> @@ -0,0 +1,22 @@
> +{ lib, buildGoModule, fetchFromGitHub }:
> +
> +buildGoModule rec {
> +  pname = "align";
> +  version = "1.1.3";
> +
> +  vendorSha256 = null;

No sooner said than done :)
