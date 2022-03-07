From: "diogox" <diogox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wails: init at 2.0.0-beta.33
Date: Mon, 07 Mar 2022 13:03:02 +0000
Message-ID: <162947.rc820683146@nixpkgs.nixlore.dev>
In-Reply-To: <162947.rc820586494@nixpkgs.nixlore.dev>
References: <162947@nixpkgs.nixlore.dev> <162947.rc820586494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162947#discussion_r820683146
X-GitHub-Login: diogox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/wails/default.nix b/pkgs/development/tools/wails/default.nix
> @@ -0,0 +1,91 @@
> +{ lib
> +, stdenv
> +, buildGoModule
> +, fetchFromGitHub
> +, pkg-config
> +, makeWrapper
> +, go

Oh, fair enough. I was testing this in my stable config :smile:
