From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-vendor: init at 1.2.0
Date: Tue, 25 May 2021 22:44:35 +0000
Message-ID: <124422.rc639255852@nixpkgs.nixlore.dev>
In-Reply-To: <124422.patch.6b304b4a113e@nixpkgs.nixlore.dev>
References: <124422@nixpkgs.nixlore.dev> <124422.patch.6b304b4a113e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124422#discussion_r639255852
X-GitHub-Login: sternenseemann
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

The list bullets didn't quite make it.
