From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] owmods-cli: init at 0.10.0
Date: Tue, 18 Apr 2023 05:16:01 +0000
Message-ID: <226771.rc1169497873@nixpkgs.nixlore.dev>
In-Reply-To: <226771.patch.06e023e4cf8e@nixpkgs.nixlore.dev>
References: <226771@nixpkgs.nixlore.dev> <226771.patch.06e023e4cf8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226771#discussion_r1169497873
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/owmods-cli/default.nix b/pkgs/applications/misc/owmods-cli/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +    installShellCompletion --cmd owmods \
> +    dist/cli/completions/owmods.{bash,fish,zsh}
> +  '';
> +
> +  meta = with lib; {
> +    description = "CLI version of the mod manager for Outer Wilds Mod Loader";
> +    longDescription = ''
> +    The CLI interface for the mod manager for the Outer Wilds Mod Loader, made with clap.

Personally, I think this longDescription is a little superfluous, as it doesn't add much.
