From: "npatsakula" <npatsakula@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cassandra-cpp-driver: init at 2.16.2
Date: Mon, 06 Jun 2022 13:02:00 +0000
Message-ID: <176535.rc890125240@nixpkgs.nixlore.dev>
In-Reply-To: <176535.rc890082028@nixpkgs.nixlore.dev>
References: <176535@nixpkgs.nixlore.dev> <176535.rc890082028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176535#discussion_r890125240
X-GitHub-Login: npatsakula
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cassandra-cpp/default.nix b/pkgs/development/libraries/cassandra-cpp/default.nix
> @@ -0,0 +1,34 @@
> +{ pkgs, examples ? false}: pkgs.stdenv.mkDerivation rec {
> +    pname = "cassandra-cpp";
> +    version = "2.16.2";
> +
> +    src = pkgs.fetchgit {

No one. Fixed!
