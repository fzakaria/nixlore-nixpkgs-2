From: "sestrella" <sestrella@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] semantic-release: init at 21.0.5
Date: Fri, 09 Jun 2023 14:08:02 +0000
Message-ID: <236683.rc1224357663@nixpkgs.nixlore.dev>
In-Reply-To: <236683.rc1224038285@nixpkgs.nixlore.dev>
References: <236683@nixpkgs.nixlore.dev> <236683.rc1224038285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236683#discussion_r1224357663
X-GitHub-Login: sestrella
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/aliases.nix b/pkgs/development/node-packages/aliases.nix
> @@ -44,6 +44,7 @@ mapAliases {
>    "@nestjs/cli" = pkgs.nest-cli; # Added 2023-05-06
>    eslint_d = pkgs.eslint_d; # Added 2023-05-26
>    manta = pkgs.node-manta; # Added 2023-05-06
> +  semantic-release = pkgs.semantic-release; # Added 2022-06-09

@ehllie thank you for the explanation. I removed the package from `aliases.nix`
