From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] replace: use CC from environment variable
Date: Mon, 27 Dec 2021 12:09:24 +0000
Message-ID: <152337.rc775472917@nixpkgs.nixlore.dev>
In-Reply-To: <152337.patch.262f850b8802@nixpkgs.nixlore.dev>
References: <152337@nixpkgs.nixlore.dev> <152337.patch.262f850b8802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152337#discussion_r775472917
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/replace/makefile.patch b/pkgs/tools/text/replace/makefile.patch
> @@ -0,0 +1,11 @@
> +--- a/Makefile	2021-11-29 16:32:12.292438858 +0800
> ++++ b/Makefile	2021-11-29 16:32:02.695427703 +0800
> +@@ -19,7 +19,7 @@
> + ifeq ($(OS),Linux)
> + 
> + # Linux C compiler flags
> +-CC = cc
> ++CC ?= cc

This one did not require patching: https://github.com/NixOS/nixpkgs/pull/151295/commits/5f6a771d30bde115672b75552f0c2f0d1c80b0a5
