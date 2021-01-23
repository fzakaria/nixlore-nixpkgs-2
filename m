From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zsh-prezto: update to unstable
Date: Sat, 23 Jan 2021 13:52:54 +0000
Message-ID: <110593.rc563155228@nixpkgs.nixlore.dev>
In-Reply-To: <110593.patch.99b3d904e73b@nixpkgs.nixlore.dev>
References: <110593@nixpkgs.nixlore.dev> <110593.patch.99b3d904e73b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110593#discussion_r563155228
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh/zsh-prezto/default.nix b/pkgs/shells/zsh/zsh-prezto/default.nix
> @@ -20,15 +22,18 @@ stdenv.mkDerivation rec {
> [...]
> +
> +  passthru.updateScript = unstableGitUpdater {};
> +
>    meta = with lib; {
>      description = "Prezto is the configuration framework for Zsh; it enriches the command line interface environment with sane defaults, aliases, functions, auto completion, and prompt themes";
>      homepage = "https://github.com/sorin-ionescu/prezto";
>      license = licenses.mit;
> -    maintainers = with maintainers; [ ];

Can you add yourself as a maintainer?
