From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-appservice-irc: add update script
Date: Wed, 18 Aug 2021 19:52:09 +0000
Message-ID: <134538.rc691557958@nixpkgs.nixlore.dev>
In-Reply-To: <134538.rc691352890@nixpkgs.nixlore.dev>
References: <134538@nixpkgs.nixlore.dev> <134538.rc691352890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134538#discussion_r691557958
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/matrix-synapse/matrix-appservice-irc/update.sh b/pkgs/servers/matrix-synapse/matrix-appservice-irc/update.sh
> @@ -0,0 +1,28 @@
> +#!/usr/bin/env nix-shell
> +#! nix-shell -i bash -p nodePackages.node2nix nodejs-12_x curl jq nix-update
> +
> +set -euo pipefail
> +# cd to the folder containing this script
> +cd $(dirname $0)

Not a shell magician, can tell you that shellcheck recommended that to me recently though :smile:
