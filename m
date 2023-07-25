From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlboiler-crbd: init at unstable-2022-06-12
Date: Tue, 25 Jul 2023 11:10:44 +0000
Message-ID: <198261.rc1273375424@nixpkgs.nixlore.dev>
In-Reply-To: <198261.rc1273306054@nixpkgs.nixlore.dev>
References: <198261@nixpkgs.nixlore.dev> <198261.rc1273306054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198261#discussion_r1273375424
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

> I don't see this version tagged in the repo, is this shorthand for 'latest commit as of date x'? (a quick online search was not helpful :))

You are correct, I gave you bad review, because I read the expression from end to start.
