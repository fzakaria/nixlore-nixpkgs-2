From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lensfun: update lensfun databases
Date: Tue, 12 Jan 2021 08:31:07 +0000
Message-ID: <108991.rc555591683@nixpkgs.nixlore.dev>
In-Reply-To: <108991.rc554656155@nixpkgs.nixlore.dev>
References: <108991@nixpkgs.nixlore.dev> <108991.rc554656155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108991#discussion_r555591683
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/lensfun/default.nix b/pkgs/development/libraries/lensfun/default.nix
> @@ -1,24 +1,43 @@
> [...]
> +    rev = "4672d765a17bfef7bc994ca7008cb717c61045d5";
> +    sha256 = "00x35xhpn55j7f8qzakb6wl1ccbljg1gqjb93jl9w3mha2bzsr41";
> +  };
> +
> +in
> +stdenv.mkDerivation {
> +  inherit pname version;
> +  src = fetchFromGitHub {

updated.
