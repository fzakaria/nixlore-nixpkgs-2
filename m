From: "implr" <implr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cockroachdb: 20.1.8 -> {20.1.17, 20.2.14, 21.1.7}
Date: Wed, 20 Oct 2021 03:50:15 +0000
Message-ID: <124378.rc732395204@nixpkgs.nixlore.dev>
In-Reply-To: <124378.rc730915427@nixpkgs.nixlore.dev>
References: <124378@nixpkgs.nixlore.dev> <124378.rc730915427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124378#discussion_r732395204
X-GitHub-Login: implr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/cockroachdb/generic.nix b/pkgs/servers/sql/cockroachdb/generic.nix
> @@ -0,0 +1,70 @@
> [...]
> +, version, sha256
> +}:
> +
> +let
> +  darwinDeps = [ libunwind libedit ];
> +  linuxDeps  = [ ncurses6 ];
> +
> +  buildInputs = if stdenv.isDarwin then darwinDeps else linuxDeps;

Oh my bad, I accidentally rebased the wrong branch, that was already fixed earlier.
