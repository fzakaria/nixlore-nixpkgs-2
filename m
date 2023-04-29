From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vkd3d and vkd3d-proton: init
Date: Sat, 29 Apr 2023 15:51:43 +0000
Message-ID: <227546.rc1181095332@nixpkgs.nixlore.dev>
In-Reply-To: <227546.patch.67a6315ba873@nixpkgs.nixlore.dev>
References: <227546@nixpkgs.nixlore.dev> <227546.patch.67a6315ba873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227546#discussion_r1181095332
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vkd3d-proton/default.nix b/pkgs/development/libraries/vkd3d-proton/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +      --replace "vkd3d_build = vcs_tag(" \
> +                "vkd3d_build = vcs_tag( fallback : '${shortRev}'", \
> +      --replace "vkd3d_version = vcs_tag(" \
> +                "vkd3d_version = vcs_tag( fallback : '${realVersion}'",
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://gitlab.winehq.org/wine/vkd3d";

oh i also just realized this should point to https://github.com/HansKristian-Work/vkd3d-proton.
