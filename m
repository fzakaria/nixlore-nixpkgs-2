From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.coq_nvim: add python dependencies
Date: Wed, 17 May 2023 16:52:48 +0000
Message-ID: <223056.rc1196811560@nixpkgs.nixlore.dev>
In-Reply-To: <223056.patch.7493289d0387@nixpkgs.nixlore.dev>
References: <223056@nixpkgs.nixlore.dev> <223056.patch.7493289d0387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223056#discussion_r1196811560
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -316,6 +316,59 @@ self: super: {
> [...]
> +        src = fetchFromGitHub {
> +          owner = "ms-jpq";
> +          repo = "std2";
> +          rev = "d6a7a719ef902e243b7bbd162defed762a27416f";
> +          fetchSubmodules = false;
> +
> +          # This maps the current version of std2 to the sha256 of its source.
> +          # Hence, if the dependency version changes in the requirements.txt, the build will fail.

Same here.
