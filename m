From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lls: init at 0.1.0
Date: Thu, 10 Nov 2022 22:45:53 +0000
Message-ID: <200214.rc1019678705@nixpkgs.nixlore.dev>
In-Reply-To: <200214.rc1019407407@nixpkgs.nixlore.dev>
References: <200214@nixpkgs.nixlore.dev> <200214.rc1019407407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200214#discussion_r1019678705
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/lls/default.nix b/pkgs/applications/networking/lls/default.nix
> @@ -0,0 +1,26 @@
> +{
> +  rustPlatform,
> +  fetchFromGitHub,
> +  lib,
> +}:
> +rustPlatform.buildRustPackage {

Applied, thanks.
