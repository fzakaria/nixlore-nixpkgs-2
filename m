From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.coq_nvim: add python dependencies
Date: Tue, 11 Apr 2023 12:39:16 +0000
Message-ID: <223056.rc1162756289@nixpkgs.nixlore.dev>
In-Reply-To: <223056.rc1160922208@nixpkgs.nixlore.dev>
References: <223056@nixpkgs.nixlore.dev> <223056.rc1160922208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223056#discussion_r1162756289
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -313,6 +313,78 @@ self: super: {
> [...]
> +      (let
> +        version = extractDepVersion "std2";
> +      in buildPythonPackage {
> +        pname = "std2";
> +        inherit version;
> +        format = "pyproject";
> +        propagatedBuildInputs = [ setuptools ];
> +        src = fetchFromGitHub ({

Done !
