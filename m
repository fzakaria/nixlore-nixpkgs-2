From: "miangraham" <miangraham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swayest-workstyle: init at 1.3.0
Date: Wed, 31 Aug 2022 15:12:00 +0000
Message-ID: <188994.rc959710637@nixpkgs.nixlore.dev>
In-Reply-To: <188994.rc958772512@nixpkgs.nixlore.dev>
References: <188994@nixpkgs.nixlore.dev> <188994.rc958772512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188994#discussion_r959710637
X-GitHub-Login: miangraham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/sway/swayest-workstyle.nix b/pkgs/applications/window-managers/sway/swayest-workstyle.nix
> @@ -0,0 +1,28 @@
> +{ lib
> +, rustPlatform
> +, fetchFromGitHub
> +}:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "swayest-workstyle";
> +  version = "1.2.7";

Addressed by latest rev which includes this: https://github.com/NixOS/nixpkgs/compare/e1c8162b15a41f493b80c1f92316f0129c507d05..8eb5b59515647e40cbddea5e1f88070511cf36a3
Let me know if you see anything else. Thanks!
