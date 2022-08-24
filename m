From: "0b11stan" <0b11stan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Adding mdfmt package
Date: Wed, 24 Aug 2022 09:33:56 +0000
Message-ID: <188040.rc953573682@nixpkgs.nixlore.dev>
In-Reply-To: <188040.rc953445760@nixpkgs.nixlore.dev>
References: <188040@nixpkgs.nixlore.dev> <188040.rc953445760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188040#discussion_r953573682
X-GitHub-Login: 0b11stan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/mdfmt/default.nix b/pkgs/development/tools/mdfmt/default.nix
> @@ -0,0 +1,25 @@
> +{
> +  lib,
> +  buildGoModule,
> +  fetchFromGitHub,
> +}:
> +buildGoModule rec {
> +  pname = "mdfmt";
> +  version = "29e3d55";

Thanks for the review, and you're right but, well, there is not much to do anymore, it's just a markdown linter.
I understand the concern howerver and would understand if the PR gets rejected.
