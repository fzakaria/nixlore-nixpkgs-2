From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ticker: init at 2.4.0
Date: Sun, 07 Feb 2021 02:15:18 +0000
Message-ID: <112167.rc571517444@nixpkgs.nixlore.dev>
In-Reply-To: <112167.rc571492352@nixpkgs.nixlore.dev>
References: <112167@nixpkgs.nixlore.dev> <112167.rc571492352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112167#discussion_r571517444
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ticker/default.nix b/pkgs/applications/misc/ticker/default.nix
> @@ -0,0 +1,22 @@
> +{ lib, buildGoModule, fetchFromGitHub }:
> +
> +buildGoModule rec {
> +  pname = "ticker";
> +  version = "2.4.0";

Looks like it was just released! Thanks.
