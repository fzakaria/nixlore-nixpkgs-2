From: "emmabastas" <emmabastas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spectre-cli: init at unstable-2022-02-05
Date: Fri, 27 May 2022 09:46:47 +0000
Message-ID: <174811.rc883454747@nixpkgs.nixlore.dev>
In-Reply-To: <174811.rc883394125@nixpkgs.nixlore.dev>
References: <174811@nixpkgs.nixlore.dev> <174811.rc883394125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174811#discussion_r883454747
X-GitHub-Login: emmabastas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/spectre-cli/default.nix b/pkgs/tools/security/spectre-cli/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +  src = fetchFromGitLab {
> +    owner = "spectre.app";
> +    repo = "cli";
> +    rev = "a5e7aab28f44b90e5bd1204126339a81f64942d2";
> +    sha256 = "1kda4jj7sh940fpy9cqfgzmwjlwnkr75lqgm3addpzpblnw6vvwr";
> +    fetchSubmodules = true;
> +    deepClone = true;
> +    leaveDotGit = true;

No reason, forgot to remove them. `fetchSubmodules` is still needed as you noticed :-)
