From: "qbit" <qbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logseq 0.6.6 -> 0.6.8
Date: Sun, 15 May 2022 01:31:23 +0000
Message-ID: <172270.rc873095472@nixpkgs.nixlore.dev>
In-Reply-To: <172270.rc873087802@nixpkgs.nixlore.dev>
References: <172270@nixpkgs.nixlore.dev> <172270.rc873087802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172270#discussion_r873095472
X-GitHub-Login: qbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/logseq/default.nix b/pkgs/applications/misc/logseq/default.nix
> @@ -20,7 +20,7 @@ stdenv.mkDerivation rec {
>    dontBuild = true;
>  
>    nativeBuildInputs = [ makeWrapper autoPatchelfHook ];
> -  buildInputs = [ stdenv.cc.cc curl expat openssl zlib ];
> +  buildInputs = [ stdenv.cc.cc curl expat git openssl zlib ];

Thanks! Added!
