From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goflow: init at 3.4.3
Date: Tue, 08 Mar 2022 17:21:02 +0000
Message-ID: <162746.rc821893641@nixpkgs.nixlore.dev>
In-Reply-To: <162746.patch.90844906317c@nixpkgs.nixlore.dev>
References: <162746@nixpkgs.nixlore.dev> <162746.patch.90844906317c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162746#discussion_r821893641
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/goflow/default.nix b/pkgs/tools/networking/goflow/default.nix
> @@ -0,0 +1,26 @@
> +{ buildGoModule
> +, fetchFromGitHub
> +, lib
> +}:
> +
> +buildGoModule rec {
> +  pname = "goflow";
> +  version = "3.4.2";

The latest version is 3.4.3, see the Git tag.
