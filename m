From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] input-remapper: 1.4.2 -> 1.5.0
Date: Sat, 01 Oct 2022 18:50:20 +0000
Message-ID: <191967.rc985132404@nixpkgs.nixlore.dev>
In-Reply-To: <191967.patch.cb27f2cf3299@nixpkgs.nixlore.dev>
References: <191967@nixpkgs.nixlore.dev> <191967.patch.cb27f2cf3299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191967#discussion_r985132404
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/input-remapper/default.nix b/pkgs/tools/inputmethods/input-remapper/default.nix
> @@ -59,9 +51,6 @@ buildPythonApplication {
> [...]
>  
>    prePatch = ''
> -    # set revision for --version output
> -    echo "COMMIT_HASH = '${input_remapper_src_rev}'" > inputremapper/commit_hash.py
> -
>      # fix FHS paths
>      substituteInPlace inputremapper/configs/data.py \
>        --replace "/usr/share/input-remapper"  "$out/usr/share/input-remapper"

Also all the () in the line below can be removed.
