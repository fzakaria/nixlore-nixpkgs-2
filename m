From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tmux-thumbs: init at 0.7.1
Date: Mon, 28 Feb 2022 01:55:38 +0000
Message-ID: <162121.rc815533923@nixpkgs.nixlore.dev>
In-Reply-To: <162121.patch.23554630946f@nixpkgs.nixlore.dev>
References: <162121@nixpkgs.nixlore.dev> <162121.patch.23554630946f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162121#discussion_r815533923
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/tmux-plugins/tmux-thumbs/fix.patch b/pkgs/misc/tmux-plugins/tmux-thumbs/fix.patch
> @@ -0,0 +1,35 @@
> [...]
> + #!/usr/bin/env bash
> + set -Eeu -o pipefail
> + 
> +-VERSION=$(grep 'version =' Cargo.toml | grep -oe "[0-9]\+.[0-9]\+.[0-9]\+")
> +-
> + # Setup env variables to be compatible with compiled and bundled installations
> + CURRENT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
> + RELEASE_DIR="${CURRENT_DIR}/target/release"

Maybe you can also remove this line to emphasize that it is not being used?
```suggestion
```
