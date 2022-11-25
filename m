From: "msm-code" <msm-code@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ursadb: 1.2.0 -> 1.5.0
Date: Fri, 25 Nov 2022 00:58:10 +0000
Message-ID: <202613.rc1031929467@nixpkgs.nixlore.dev>
In-Reply-To: <202613.rc1031534651@nixpkgs.nixlore.dev>
References: <202613@nixpkgs.nixlore.dev> <202613.rc1031534651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202613#discussion_r1031929467
X-GitHub-Login: msm-code
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/ursadb/default.nix b/pkgs/servers/ursadb/default.nix
> @@ -1,38 +1,46 @@
> [...]
> +      --replace "target_clangformat_setup(ursadb_test)" "" \
> +      --replace 'target_include_directories(ursadb_test PUBLIC ${"$"}{CMAKE_SOURCE_DIR})' "" \
> +      --replace "ursadb_test" ""
>    '';
>  
>    installPhase = ''
>      mkdir -p $out/bin
> +

Looks like you're right - I've removed it altogether.
