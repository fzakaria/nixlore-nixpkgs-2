From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tautulli: add some missing files, update licence and update 2.8.0 -> 2.8.1
Date: Sun, 09 Jan 2022 00:52:57 +0000
Message-ID: <154019.rc780721800@nixpkgs.nixlore.dev>
In-Reply-To: <154019.patch.72af5962468c@nixpkgs.nixlore.dev>
References: <154019@nixpkgs.nixlore.dev> <154019.patch.72af5962468c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154019#discussion_r780721800
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/tautulli/default.nix b/pkgs/servers/tautulli/default.nix
> @@ -17,7 +17,10 @@ buildPythonApplication rec {
>  
>    installPhase = ''
>      mkdir -p $out/bin $out/libexec/tautulli
> -    cp -R contrib data lib plexpy Tautulli.py $out/libexec/tautulli
> +    cp -R contrib data lib plexpy Tautulli.py CHANGELOG.md $out/libexec/tautulli
> +
> +    echo "master" > $out/libexec/tautulli/branch.txt
> +    echo "v${version}" > $out/libexec/tautulli/version.txt

Is this useful for the functioning of this software?
