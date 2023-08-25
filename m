From: "PowerUser64" <PowerUser64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bespokesynth: update to latest commit
Date: Fri, 25 Aug 2023 22:25:04 +0000
Message-ID: <242698.rc1306190475@nixpkgs.nixlore.dev>
In-Reply-To: <242698.rc1305782033@nixpkgs.nixlore.dev>
References: <242698@nixpkgs.nixlore.dev> <242698.rc1305782033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242698#discussion_r1306190475
X-GitHub-Login: PowerUser64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/bespokesynth/default.nix b/pkgs/applications/audio/bespokesynth/default.nix
> @@ -58,28 +59,24 @@ let
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "BespokeSynth";
>      repo = pname;
> -    rev = "v${version}";
> -    sha256 = "sha256-PN0Q6/gI1PeMaF/8EZFGJdLR8JVHQZfWunAhOIQxkHw=";
> +    rev = "71134ce432dd15ae773cd49ac7c6e436d37e8a46";
> +    hash = "sha256-pEifqbzJYI0EnGRQL0a0hzNkUw4+ZE6mrMGUVngzTZY=";

Sorry, I should have left a comment saying I did so. I updated to the latest commit because I learned the stable version had broken jedi functionality (python autocomplete) on MacOS. Since I don't know how long it was going to be until the next release (or opportunity to update this package), I went ahead and updated to the latest commit (which fixed this). I skipped updating the version number because I saw it as basically being a hotfix to v1.2.0, but I should probably mark it as unstable. Should I mark it as `v1.2.0-unstable` or would the date of the commit be better?
