From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docs/stdenv: Document updateScript features
Date: Tue, 21 Mar 2023 00:32:11 +0000
Message-ID: <200951.rc1142797131@nixpkgs.nixlore.dev>
In-Reply-To: <200951.rc1021520875@nixpkgs.nixlore.dev>
References: <200951@nixpkgs.nixlore.dev> <200951.rc1021520875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200951#discussion_r1142797131
X-GitHub-Login: jtojnar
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

I have elaborated on the modes and added what happens after.
