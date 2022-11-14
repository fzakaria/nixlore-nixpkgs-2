From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docs/stdenv: Document updateScript features
Date: Mon, 14 Nov 2022 13:15:25 +0000
Message-ID: <200951.rc1021520875@nixpkgs.nixlore.dev>
In-Reply-To: <200951.patch.90074803e6bb@nixpkgs.nixlore.dev>
References: <200951@nixpkgs.nixlore.dev> <200951.patch.90074803e6bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200951#discussion_r1021520875
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -309,13 +309,51 @@ The attribute can also contain a list, a script followed by arguments to be pass
> [...]
> +  attrPath = pname;
> +  supportedFeatures = [ … ];
> +};
> +```
> +
> +##### How update scripts are executed? {#var-passthru-updateScript-execution}
> +
> +For information about how to run update scripts, run `nix-shell maintainers/scripts/update.nix` in the root of Nixpkgs repository. The script offers several modes for finding and executing update scripts.

Which are these modes? Also please link to `update.nix`, otherwise there are additional steps to find out what it actually does, since it's not documented here.
