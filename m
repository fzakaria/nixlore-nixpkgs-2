From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodePackages.musescore-downloader: use buildNpmPackage
Date: Sat, 19 Aug 2023 20:39:15 +0000
Message-ID: <250250.rc1299263607@nixpkgs.nixlore.dev>
In-Reply-To: <250250.patch.8c9f272219be@nixpkgs.nixlore.dev>
References: <250250@nixpkgs.nixlore.dev> <250250.patch.8c9f272219be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250250#discussion_r1299263607
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/dl-librescore/default.nix b/pkgs/tools/audio/dl-librescore/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  npmDepsHash = "sha256-XJtJGeTviJNTyrmafaP7qxlOBcbMq9gF14IUWetocyM=";
> +
> +  meta = {
> +    description = "Download sheet music";
> +    homepage = "https://github.com/LibreScore/dl-librescore";
> +    license = lib.licenses.mit;
> +    mainProgram = "dl-librescore";
> +    maintainers = with lib.maintainers; [ ];

@ners Do you want to be the maintainer?
