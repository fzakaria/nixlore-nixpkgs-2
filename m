From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlboiler-crbd: init at unstable-2022-06-12
Date: Tue, 25 Jul 2023 11:06:58 +0000
Message-ID: <198261.rc1273371649@nixpkgs.nixlore.dev>
In-Reply-To: <198261.patch.887828e3ca3c@nixpkgs.nixlore.dev>
References: <198261@nixpkgs.nixlore.dev> <198261.patch.887828e3ca3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198261#discussion_r1273371649
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/database/sqlboiler-crdb/default.nix b/pkgs/development/tools/database/sqlboiler-crdb/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +buildGoModule rec {
> +  pname = "sqlboiler-crbd";
> +  version = "unstable-2022-06-12";
> +
> +  src = fetchFromGitHub {
> +    owner = "glerchundi";
> +    repo = "sqlboiler-crdb";
> +    rev = version;

Oh I'm sorry, this won't work. You have to put the commit hash manually. If you have tested this locally, it has evaluated because the `sha256` is the same.
