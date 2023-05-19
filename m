From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.coq_nvim: add python dependencies
Date: Fri, 19 May 2023 07:40:48 +0000
Message-ID: <223056.rc1198648406@nixpkgs.nixlore.dev>
In-Reply-To: <223056.rc1196811441@nixpkgs.nixlore.dev>
References: <223056@nixpkgs.nixlore.dev> <223056.rc1196811441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223056#discussion_r1198648406
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -316,6 +316,59 @@ self: super: {
> [...]
> +        src = fetchFromGitHub {
> +          owner = "ms-jpq";
> +          repo = "pynvim_pp";
> +          rev = "91d91ec0cb173ce19d8c93c7999f5038cf08c046";
> +          fetchSubmodules = false;
> +
> +          # This maps the current version of pynvim_pp to the sha256 of its source.
> +          # Hence, if the dependency version changes in the requirements.txt, the build will fail.

Done !
