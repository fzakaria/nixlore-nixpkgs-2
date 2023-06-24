From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dotnet: misc fixes
Date: Sat, 24 Jun 2023 19:55:11 +0000
Message-ID: <239622.rc1240930413@nixpkgs.nixlore.dev>
In-Reply-To: <239622.rc1240918200@nixpkgs.nixlore.dev>
References: <239622@nixpkgs.nixlore.dev> <239622.rc1240918200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239622#discussion_r1240930413
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/update-dotnet-lockfiles.nix b/maintainers/scripts/update-dotnet-lockfiles.nix
> @@ -0,0 +1,63 @@
> [...]
> +
> +  packages =
> +    packagesWith (pkgs: pkgs ? fetch-deps) pkgs;
> +
> +  helpText = ''
> +    Please run:
> +
> +        % nix-shell maintainers/scripts/update-dotnet-lockfiles.nix

yeah, you currently need to allow some insecure/nonfree stuff in order to create all the lockfiles.
