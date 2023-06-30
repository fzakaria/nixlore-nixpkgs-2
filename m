From: "neosimsim" <neosimsim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cockroachdb-bin: init at 23.1.7
Date: Fri, 30 Jun 2023 08:53:17 +0000
Message-ID: <240683.rc1247616470@nixpkgs.nixlore.dev>
In-Reply-To: <240683.rc1247608829@nixpkgs.nixlore.dev>
References: <240683@nixpkgs.nixlore.dev> <240683.rc1247608829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240683#discussion_r1247616470
X-GitHub-Login: neosimsim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/cockroachdb/default.nix b/pkgs/servers/sql/cockroachdb/default.nix
> @@ -1,70 +1,52 @@
> [...]
> -  buildInputs = if stdenv.isDarwin then darwinDeps else linuxDeps;
> -  nativeBuildInputs = [ installShellFiles cmake xz which autoconf ];
> -
> -in
> -buildGoPackage rec {
> -  pname = "cockroach";
> +  name = "cockroach";
>    version = "20.1.8";

I would suggest du bump it later.
