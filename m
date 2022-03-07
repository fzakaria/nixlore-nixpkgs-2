From: "ianmjones" <ianmjones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wails: init at 2.0.0-beta.33
Date: Mon, 07 Mar 2022 11:17:31 +0000
Message-ID: <162947.rc820608801@nixpkgs.nixlore.dev>
In-Reply-To: <162947.rc820586494@nixpkgs.nixlore.dev>
References: <162947@nixpkgs.nixlore.dev> <162947.rc820586494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162947#discussion_r820608801
X-GitHub-Login: ianmjones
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

Hmm, I don't think so. As this PR is based on `unstable` where `go` is already at 1.17.x, this is unnecessary.
