From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [WIP] vscode-extensions: support multiple extension registries
Date: Tue, 04 May 2021 20:05:32 +0000
Message-ID: <121583.rc626069551@nixpkgs.nixlore.dev>
In-Reply-To: <121583.r651618869@nixpkgs.nixlore.dev>
References: <121583@nixpkgs.nixlore.dev> <121583.r651618869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121583#discussion_r626069551
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/query_openvsx_metadata.sh b/pkgs/misc/vscode-extensions/query_openvsx_metadata.sh
> @@ -0,0 +1,41 @@
> +#!/usr/bin/env nix-shell
> +#! nix-shell -i bash -p curl jq unzip
> +
> +function clean_up() {
> +    TDIR="${TMPDIR:-/tmp}"
> +    echo "Script killed, cleaning up tempdirs: $TDIR/vscode_exts_*"
> +    rm -Rf "$TDIR/vscade_exts_*"

Typo, shouldn't be `vscode_exts_*`?
