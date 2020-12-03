From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Add Symbiflow + prjxray for OSS Xilinx FPGA development
Date: Thu, 03 Dec 2020 08:07:08 +0000
Message-ID: <105709.rc534872457@nixpkgs.nixlore.dev>
In-Reply-To: <105709.patch.7d9c73682480@nixpkgs.nixlore.dev>
References: <105709@nixpkgs.nixlore.dev> <105709.patch.7d9c73682480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105709#discussion_r534872457
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/misc/prjxray-db/default.nix b/pkgs/data/misc/prjxray-db/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +
> +    DBDIR="$out/share/symbiflow/prjxray-db/"
> +    DB_CONFIG="$out/bin/prjxray-config"
> +
> +    mkdir -p $DBDIR
> +    mkdir -p $out/bin

```suggestion
    mkdir -p $DBDIR $out/bin
```
