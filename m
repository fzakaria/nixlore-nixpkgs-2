From: "qoelet" <qoelet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plr: init at 8.4.1
Date: Mon, 01 Feb 2021 13:38:12 +0000
Message-ID: <91155.rc567830778@nixpkgs.nixlore.dev>
In-Reply-To: <91155.rc567463628@nixpkgs.nixlore.dev>
References: <91155@nixpkgs.nixlore.dev> <91155.rc567463628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91155#discussion_r567830778
X-GitHub-Login: qoelet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/plr.nix b/pkgs/servers/sql/postgresql/ext/plr.nix
> @@ -0,0 +1,27 @@
> [...]
> +stdenv.mkDerivation rec {
> +  name = "plr";
> +  src = fetchFromGitHub {
> +    owner = "postgres-plr";
> +    repo = "plr";
> +    rev = "c82fe1984b51f53ce7a4ad6853815bc9554fa390";
> +    sha256 = "1cnjkrxk9s14n7p25bv7zwibw8q379ajhqpik66rw80mwci44xka";
> +  };

@SuperSandro2000 updated the PR, now set to 8.4.1.
