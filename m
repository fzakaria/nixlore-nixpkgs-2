From: "schuelermine" <schuelermine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hollywood: init at 1.22
Date: Tue, 21 Jun 2022 11:09:25 +0000
Message-ID: <178252.rc902481805@nixpkgs.nixlore.dev>
In-Reply-To: <178252.rc902098994@nixpkgs.nixlore.dev>
References: <178252@nixpkgs.nixlore.dev> <178252.rc902098994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178252#discussion_r902481805
X-GitHub-Login: schuelermine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/hollywood/default.nix b/pkgs/applications/misc/hollywood/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  patches = [
> +    ./nixos-paths.patch
> +    ./remove-speedometer.patch
> +    ./remove-wallstreet.patch
> +  ];
> +  buildPhase = "";
> +  installPhase = ''
> +    mkdir -p $out

Done
