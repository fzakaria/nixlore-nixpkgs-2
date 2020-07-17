From: "skykanin" <skykanin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spacevim: init at v1.5.0
Date: Fri, 17 Jul 2020 21:42:18 +0000
Message-ID: <93365.rc456686539@nixpkgs.nixlore.dev>
In-Reply-To: <93365.patch.01f5b9aabaed@nixpkgs.nixlore.dev>
References: <93365@nixpkgs.nixlore.dev> <93365.patch.01f5b9aabaed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93365#discussion_r456686539
X-GitHub-Login: skykanin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/spacevim/default.nix b/pkgs/applications/editors/spacevim/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +  spacevimdir = writeTextDir "/init.toml" config;
> +
> +  spacevim = mkDerivation {
> +    name = "spacevim";
> +    src = fetchFromGitHub {
> +      owner = "SpaceVim";
> +      repo = "SpaceVim";
> +      rev = "c937c0e2fd37207c36c8c5e53b36c41d7222fee6";

You should be using the latest release of spacevim (1.4.0 of writing this) and not a random commit. You would also need to add the `version` field, switch from `name` to `pname` and update the PR to match the version.
