From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] faq: init at unstable-2022-01-09
Date: Wed, 05 Jul 2023 08:33:59 +0000
Message-ID: <170286.rc1252753904@nixpkgs.nixlore.dev>
In-Reply-To: <170286.rc1252746821@nixpkgs.nixlore.dev>
References: <170286@nixpkgs.nixlore.dev> <170286.rc1252746821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170286#discussion_r1252753904
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/faq/default.nix b/pkgs/development/tools/faq/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +, fetchFromGitHub
> +, jq
> +, oniguruma
> +}:
> +
> +buildGoModule rec {
> +  pname = "faq";
> +  version = "0.0.7";

And also, it'd be nice to mention in a comment near the `version = ` line why don't you take the last release version.
