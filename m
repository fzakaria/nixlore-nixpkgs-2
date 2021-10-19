From: "cyclic-pentane" <cyclic-pentane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] snis: init at 20211017
Date: Tue, 19 Oct 2021 15:01:04 +0000
Message-ID: <142034.rc731964042@nixpkgs.nixlore.dev>
In-Reply-To: <142034.rc731600708@nixpkgs.nixlore.dev>
References: <142034@nixpkgs.nixlore.dev> <142034.rc731600708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142034#discussion_r731964042
X-GitHub-Login: cyclic-pentane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/snis/default.nix b/pkgs/games/snis/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +, sox
> +, libopus
> +, openscad
> +}:
> +
> +stdenv.mkDerivation {
> +  pname = "snis_launcher";
> +  version = "20211017";

Yes, that's more readable
