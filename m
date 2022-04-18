From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wp4nix: init at 1.0.0
Date: Mon, 18 Apr 2022 18:37:51 +0000
Message-ID: <169183.rc852322344@nixpkgs.nixlore.dev>
In-Reply-To: <169183.rc852196181@nixpkgs.nixlore.dev>
References: <169183@nixpkgs.nixlore.dev> <169183.rc852196181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169183#discussion_r852322344
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/wp4nix/default.nix b/pkgs/development/tools/wp4nix/default.nix
> @@ -0,0 +1,30 @@
> +{ lib, buildGoModule, fetchFromGitLab, nix, subversion }:
> +
> +buildGoModule rec {
> +  pname = "wp4nix";
> +  version = "1.0.0";

same, tbh
