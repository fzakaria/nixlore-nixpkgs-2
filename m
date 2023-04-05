From: "G3zz" <G3zz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/darwin-builder: add disk space options
Date: Wed, 05 Apr 2023 09:47:33 +0000
Message-ID: <224480.rc1158286636@nixpkgs.nixlore.dev>
In-Reply-To: <224480.rc1157397410@nixpkgs.nixlore.dev>
References: <224480@nixpkgs.nixlore.dev> <224480.rc1157397410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224480#discussion_r1158286636
X-GitHub-Login: G3zz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/special/darwin-builder.section.md b/doc/builders/special/darwin-builder.section.md
> @@ -61,3 +61,74 @@ builders-use-substitutes = true
> [...]
> +
> +## Example flake usage
> +
> +```
> +{
> +  inputs = {
> +    nixpkgs.url = "path:/Users/geraint.ballinger/Documents/personal/nixpkgs";
> +    nixpkgs-unstable.url = github:NixOS/nixpkgs/nixpkgs-unstable;

Sure, good idea - I'll do that
