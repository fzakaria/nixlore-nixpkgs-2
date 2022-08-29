From: "schuelermine" <schuelermine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add Black Box terminal & Marble library
Date: Mon, 29 Aug 2022 13:06:05 +0000
Message-ID: <188609.rc957300255@nixpkgs.nixlore.dev>
In-Reply-To: <188609.rc957245537@nixpkgs.nixlore.dev>
References: <188609@nixpkgs.nixlore.dev> <188609.rc957245537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188609#discussion_r957300255
X-GitHub-Login: schuelermine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1699,6 +1699,48 @@ with pkgs;
> [...]
> +      propagatedBuildInputs = attrs.propagatedBuildInputs ++ [
> +        gtk4
> +      ];
> +      mesonFlags = attrs.mesonFlags ++ [
> +        "-Dgtk4=true"
> +      ];
> +    });
> +  };

OK, sure
