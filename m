From: "bzizou" <bzizou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] autosuspend: init at 4.0.0
Date: Tue, 05 Oct 2021 06:18:30 +0000
Message-ID: <140532.rc721920123@nixpkgs.nixlore.dev>
In-Reply-To: <140532.rc721912707@nixpkgs.nixlore.dev>
References: <140532@nixpkgs.nixlore.dev> <140532.rc721912707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140532#discussion_r721920123
X-GitHub-Login: bzizou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/autosuspend/default.nix b/pkgs/os-specific/linux/autosuspend/default.nix
> @@ -0,0 +1,34 @@
> +{ lib, fetchFromGitHub, python3Packages, python3 }:
> +
> +let
> +  pythonPackages = python3Packages;
> +in

That's right :-D
