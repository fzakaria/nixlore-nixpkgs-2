From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phosh-mobile-settings: init at 0.21.1
Date: Sat, 26 Nov 2022 09:21:30 +0000
Message-ID: <193845.rc1032762685@nixpkgs.nixlore.dev>
In-Reply-To: <193845.patch.0f590bc2ccd2@nixpkgs.nixlore.dev>
References: <193845@nixpkgs.nixlore.dev> <193845.patch.0f590bc2ccd2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193845#discussion_r1032762685
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/phosh/phosh-mobile-settings.nix b/pkgs/applications/window-managers/phosh/phosh-mobile-settings.nix
> @@ -0,0 +1,66 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "phosh-mobile-settings";
> +  version = "0.21.1";
> +
> +  src = fetchFromGitLab {
> +    domain = "gitlab.gnome.org";
> +    owner = "guidog";
> +    repo = pname;

I generally prefer the repo to not depend on the pname.
