From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] replay-io: init at 20220516-372662e7c79d-a9c63f38ea9b, replay-node-cli: init at 20220506-096c12cb47eb-a1d05f422dff
Date: Sat, 16 Apr 2022 08:16:16 +0000
Message-ID: <166813.rc851601756@nixpkgs.nixlore.dev>
In-Reply-To: <166813.patch.9668f99fa2d4@nixpkgs.nixlore.dev>
References: <166813@nixpkgs.nixlore.dev> <166813.patch.9668f99fa2d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166813#discussion_r851601756
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/replay-io/update.sh b/pkgs/development/tools/replay-io/update.sh
> @@ -0,0 +1,29 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i bash -p curl jq gnused
> +
> +# e.g. linux-gecko-20220331-59d0a686993f-ffd8d6280276
> +BUILD_ID=$(curl https://static.replay.io/downloads/linux-replay.json | jq .buildId -r)

any reason against prefixing the code with e.g. a `set -euxo pipefail`?
