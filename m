From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-stage-control: init at 1.17.0
Date: Wed, 06 Jul 2022 14:42:28 +0000
Message-ID: <170464.rc914926671@nixpkgs.nixlore.dev>
In-Reply-To: <170464.rc914890858@nixpkgs.nixlore.dev>
References: <170464@nixpkgs.nixlore.dev> <170464.rc914890858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170464#discussion_r914926671
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/open-stage-control/generate-dependencies.sh b/pkgs/applications/audio/open-stage-control/generate-dependencies.sh
> @@ -0,0 +1,14 @@
> +#!/usr/bin/env nix-shell
> +#! nix-shell -i bash -p nodePackages.node2nix
> +
> +# Download package.json from the release
> +curl https://raw.githubusercontent.com/jean-emmanuel/open-stage-control/v1.17.0/package.json | grep -v '"electron"\|"electron-installer-debian"\|"electron-packager"\|"electron-packager-plugin-non-proprietary-codecs-ffmpeg"' >package.json

I've put a variable at the top of the script for now. Let me know if something else would be better. Thank you!
