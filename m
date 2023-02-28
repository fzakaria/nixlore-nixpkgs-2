From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bkt: init at version 0.6.1
Date: Tue, 28 Feb 2023 14:37:08 +0000
Message-ID: <218803.rc1120166746@nixpkgs.nixlore.dev>
In-Reply-To: <218803.patch.f5c317d5ac5e@nixpkgs.nixlore.dev>
References: <218803@nixpkgs.nixlore.dev> <218803.patch.f5c317d5ac5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218803#discussion_r1120166746
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/bkt/default.nix b/pkgs/tools/misc/bkt/default.nix
> @@ -0,0 +1,30 @@
> +{ rustPlatform
> +, fetchFromGitHub
> +, lib
> +, doCheck ? true
> +, withFeatures ? p: p

Why is this a function? It'd make more sense for this to just be the list of features
