From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlboiler-crbd: init at unstable-2022-06-12
Date: Tue, 25 Jul 2023 12:09:24 +0000
Message-ID: <198261.rc1273436146@nixpkgs.nixlore.dev>
In-Reply-To: <198261.rc1273306054@nixpkgs.nixlore.dev>
References: <198261@nixpkgs.nixlore.dev> <198261.rc1273306054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198261#discussion_r1273436146
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/database/sqlboiler-crdb/default.nix b/pkgs/development/tools/database/sqlboiler-crdb/default.nix
> @@ -0,0 +1,25 @@
> +{ buildGoModule, fetchFromGitHub, lib }:
> +
> +buildGoModule rec {
> +  pname = "sqlboiler-crbd";
> +  version = "7b35c4d19c05fdc53d1efdcc074f20ee6b56f340";

The `version` attribute should be `unstable-{DATE}` and the `rev` attribute in `fetchFromGitHub` should be the commit hash. Use `git grep 'version = "unstable'` to see other examples.
