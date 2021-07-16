From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] asciidoc: support cross-compilation
Date: Fri, 16 Jul 2021 06:00:34 +0000
Message-ID: <130305.rc670986604@nixpkgs.nixlore.dev>
In-Reply-To: <130305.rc670827012@nixpkgs.nixlore.dev>
References: <130305@nixpkgs.nixlore.dev> <130305.rc670827012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130305#discussion_r670986604
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/asciidoc/default.nix b/pkgs/tools/typesetting/asciidoc/default.nix
> @@ -158,6 +160,7 @@ stdenv.mkDerivation rec {
>    };
>  
>    nativeBuildInputs = [ python3 unzip autoreconfHook ];
> +  buildInputs = [ python3 ];

I've now enabled strictDeps, and it's needed in both nativeBuildInputs and buildInputs. So let's leave it like it is.
