From: "heph2" <heph2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goflow: init at 3.4.3
Date: Tue, 08 Mar 2022 17:35:20 +0000
Message-ID: <162746.rc821906907@nixpkgs.nixlore.dev>
In-Reply-To: <162746.rc821893641@nixpkgs.nixlore.dev>
References: <162746@nixpkgs.nixlore.dev> <162746.rc821893641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162746#discussion_r821906907
X-GitHub-Login: heph2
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

yep. Just changed the version :D
