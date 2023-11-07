From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: wrap phase running actions of genericBuild
Date: Tue, 07 Nov 2023 00:59:34 +0000
Message-ID: <230874.rc1384220263@nixpkgs.nixlore.dev>
In-Reply-To: <230874.patch.707a5c09db95@nixpkgs.nixlore.dev>
References: <230874@nixpkgs.nixlore.dev> <230874.patch.707a5c09db95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230874#discussion_r1384220263
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -1539,6 +1539,44 @@ showPhaseFooter() {
>  }
>  
>  
> +runPhase() {
> +    local curPhase="${1%Phase}Phase"

Let's not do this
