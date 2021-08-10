From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obfuscate: init at unstable
Date: Tue, 10 Aug 2021 14:01:17 +0000
Message-ID: <112324.rc686049265@nixpkgs.nixlore.dev>
In-Reply-To: <112324.patch.2a5aeabfccc6@nixpkgs.nixlore.dev>
References: <112324@nixpkgs.nixlore.dev> <112324.patch.2a5aeabfccc6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112324#discussion_r686049265
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/obfuscate/default.nix b/pkgs/applications/misc/obfuscate/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +  pname = "obfuscate";
> +  version = "unstable"; # latest tag v0.0.2 is broken
> +
> +  src = fetchgit {
> +    url = "https://gitlab.gnome.org/World/obfuscate.git";
> +    rev = "1ec7e2d2b1a78c15a98cdb76be6a1d285accfa54";
> +    sha256 = "1v58ma9gb2nrin2d2q2ww2qdhyd51blldnycljpf0qf1j6zj83cp";
> +  };

Please use fetchFromGitLab.
