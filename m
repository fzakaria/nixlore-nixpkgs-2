From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] stdenv: drop remove unnecessary env var
Date: Mon, 16 Jan 2023 18:19:58 +0000
Message-ID: <210993.rc1071499009@nixpkgs.nixlore.dev>
In-Reply-To: <210993.rc1071497654@nixpkgs.nixlore.dev>
References: <210993@nixpkgs.nixlore.dev> <210993.rc1071497654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210993#discussion_r1071499009
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -1512,14 +1502,14 @@ showPhaseFooter() {
>      local startTime="$2"
>      local endTime="$3"
>      local delta=$(( endTime - startTime ))
> -    (( $delta < 30 )) && return
> +    (( delta < 30 )) && return

Yeah 

`SC2004 (style): $/${} is unnecessary on arithmetic variables.`
