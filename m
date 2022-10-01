From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] input-remapper: 1.4.2 -> 1.5.0
Date: Sat, 01 Oct 2022 20:34:11 +0000
Message-ID: <191967.rc985141957@nixpkgs.nixlore.dev>
In-Reply-To: <191967.rc985132404@nixpkgs.nixlore.dev>
References: <191967@nixpkgs.nixlore.dev> <191967.rc985132404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191967#discussion_r985141957
X-GitHub-Login: LunNova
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

Done
