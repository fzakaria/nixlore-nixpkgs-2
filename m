From: "dguenther" <dguenther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-server: 3.9.0 -> 3.12.0
Date: Mon, 01 Nov 2021 06:23:06 +0000
Message-ID: <143930.rc739980582@nixpkgs.nixlore.dev>
In-Reply-To: <143930.rc739883416@nixpkgs.nixlore.dev>
References: <143930@nixpkgs.nixlore.dev> <143930.rc739883416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143930#discussion_r739980582
X-GitHub-Login: dguenther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/code-server/default.nix b/pkgs/servers/code-server/default.nix
> @@ -43,12 +43,43 @@ in stdenv.mkDerivation rec {
>      '';
>    };
>  
> +  esbuild-code-server-build = buildGoModule rec {

👍 Updated this to use the nixpkgs one and patch the JS client with the version of the nixpkgs esbuild.
