From: "OmnipotentEntity" <OmnipotentEntity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geant4: 10.6.1 -> 10.6.2
Date: Fri, 05 Jun 2020 11:21:15 +0000
Message-ID: <89181.rc435856768@nixpkgs.nixlore.dev>
In-Reply-To: <89181.rc432686886@nixpkgs.nixlore.dev>
References: <89181@nixpkgs.nixlore.dev> <89181.rc432686886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89181#discussion_r435856768
X-GitHub-Login: OmnipotentEntity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/physics/geant4/datasets.nix b/pkgs/development/libraries/physics/geant4/datasets.nix
> @@ -37,76 +44,84 @@ in
> [...]
> +      envvars = [ "REALSURFACE" ];
> +    }
> +
> +    {
> +      name = "G4TENDL";
> +      version = "1.3.2";
> +      sha256 = "0jdqmz3rz5a7yrq1mli6dj3bnmn73igf4fdxwfbl3rxywg38fa9v";
> +      envvars = [ "PROTONHP" "DEUTERONHP" "TRITONHP" "HE3HP" "ALPHAHP" ];

Double-checked, yeah, apparently they added that since the last time I used it. That's really nice, and it makes the change a lot smaller.
