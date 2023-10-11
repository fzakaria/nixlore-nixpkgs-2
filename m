From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] incus: init at 0.1
Date: Wed, 11 Oct 2023 04:44:15 +0000
Message-ID: <260344.rc1354069583@nixpkgs.nixlore.dev>
In-Reply-To: <260344.r1669900204@nixpkgs.nixlore.dev>
References: <260344@nixpkgs.nixlore.dev> <260344.r1669900204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260344#discussion_r1354069583
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cowsql/default.nix b/pkgs/development/libraries/cowsql/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +}:
> +stdenv.mkDerivation rec {
> +  pname = "cowsql";
> +  version = "unstable-2023-09-21";
> +
> +  src = fetchFromGitHub {
> +    owner = "cowsql";
> +    repo = pname;

this shouldn't be `pname` is it's semantically different.
