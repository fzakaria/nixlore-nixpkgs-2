From: "raphaelr" <raphaelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dotnet: misc fixes
Date: Sat, 24 Jun 2023 18:51:56 +0000
Message-ID: <239622.rc1240918200@nixpkgs.nixlore.dev>
In-Reply-To: <239622.patch.ee8ba995a746@nixpkgs.nixlore.dev>
References: <239622@nixpkgs.nixlore.dev> <239622.patch.ee8ba995a746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239622#discussion_r1240918200
X-GitHub-Login: raphaelr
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

I get the following error when running this:
> error: Package ‘nodejs-16.20.1’ in /home/raphi/src/nixpkgs/pkgs/development/web/nodejs/v16.nix:13 is marked as insecure, refusing to evaluate.
