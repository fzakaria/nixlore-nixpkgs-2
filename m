From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-langservers-extracted: repackage with buildNpmPackage
Date: Wed, 14 Jun 2023 20:46:19 +0000
Message-ID: <234888.rc1230150579@nixpkgs.nixlore.dev>
In-Reply-To: <234888.patch.e45eeed3410a@nixpkgs.nixlore.dev>
References: <234888@nixpkgs.nixlore.dev> <234888.patch.e45eeed3410a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234888#discussion_r1230150579
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/aliases.nix b/pkgs/development/node-packages/aliases.nix
> @@ -41,9 +41,9 @@ mapAliases {
>    "@antora/cli" = pkgs.antora; # Added 2023-05-06
>    "@githubnext/github-copilot-cli" = pkgs.github-copilot-cli; # Added 2023-05-02
>    "@google/clasp" = pkgs.google-clasp; # Added 2023-05-07
> -  "@nestjs/cli" = pkgs.nest-cli; # Added 2023-05-06
> -  eslint_d = pkgs.eslint_d; # Added 2023-05-26

Where did that entry go?
