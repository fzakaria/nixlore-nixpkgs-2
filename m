From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-vendor: init at 1.2.0
Date: Wed, 26 May 2021 09:05:54 +0000
Message-ID: <124422.rc639539875@nixpkgs.nixlore.dev>
In-Reply-To: <124422.rc639255852@nixpkgs.nixlore.dev>
References: <124422@nixpkgs.nixlore.dev> <124422.rc639255852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124422#discussion_r639539875
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git-vendor/default.nix b/pkgs/applications/version-management/git-and-tools/git-vendor/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +  meta = {
> +    description = "A git command for managing vendored dependencies";
> +    longDescription = ''
> +      git-vendor is a wrapper around git-subtree commands for checking out and updating vendored dependencies.
> +
> +      By default git-vendor conforms to the pattern used for vendoring golang dependencies:
> +
> +          Dependencies are stored under vendor/ directory in the repo.

thx
