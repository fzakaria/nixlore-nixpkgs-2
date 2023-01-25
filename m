From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tbox: init at 1.7.3
Date: Wed, 25 Jan 2023 00:14:30 +0000
Message-ID: <212435.rc1086077909@nixpkgs.nixlore.dev>
In-Reply-To: <212435.patch.833fef05858a@nixpkgs.nixlore.dev>
References: <212435@nixpkgs.nixlore.dev> <212435.patch.833fef05858a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212435#discussion_r1086077909
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tbox/default.nix b/pkgs/development/libraries/tbox/default.nix
> @@ -0,0 +1,27 @@
> +{ lib
> +, stdenv
> +, fetchFromGitHub
> +, configureFlags ? [ "--demo=n" ]

Does it has a lot of possible configureFlags that deserve a arg?
