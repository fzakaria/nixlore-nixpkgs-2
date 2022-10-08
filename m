From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pyqt6-webengine: init
Date: Sat, 08 Oct 2022 20:22:32 +0000
Message-ID: <194833.rc990691551@nixpkgs.nixlore.dev>
In-Reply-To: <194833.rc990608949@nixpkgs.nixlore.dev>
References: <194833@nixpkgs.nixlore.dev> <194833.rc990608949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194833#discussion_r990691551
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/qutebrowser/default.nix b/pkgs/applications/networking/browsers/qutebrowser/default.nix
> @@ -1,41 +1,60 @@
> [...]
> +
>    # the release tarballs are different from the git checkout!
> -  src = fetchurl {
> +  src = if isQt6 then
> +    fetchFromGitHub {
> +      owner = "qutebrowser";
> +      repo = "qutebrowser";
> +      rev = "5e11e6c7d413cf5c77056ba871a545aae1cfd66a";

done
