From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] devilutionx: 1.3.0 -> 1.4.0
Date: Sun, 17 Apr 2022 04:06:45 +0000
Message-ID: <169005.rc851699591@nixpkgs.nixlore.dev>
In-Reply-To: <169005.patch.db4a2977daef@nixpkgs.nixlore.dev>
References: <169005@nixpkgs.nixlore.dev> <169005.patch.db4a2977daef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169005#discussion_r851699591
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/devilutionx/default.nix b/pkgs/games/devilutionx/default.nix
> @@ -16,57 +18,75 @@
> [...]
> +
> +  # fork with patches, far behind upstream
> +  libzt = fetchFromGitHub rec {
> +    owner = "diasurgical";
> +    repo = "libzt";
> +    fetchSubmodules = true;
> +    rev = "a34ba7f1cc2e41b05badd25d1b01fdc5fd2f4e02";
> +    sha256 = "sha256-tyIPt+7OTi5W+5X/ixQP1puOKdhrqRZtpwXlWFBFpc8=";

(same for these as well)
