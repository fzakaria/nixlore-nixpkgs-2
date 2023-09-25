From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: improve build phases output
Date: Mon, 25 Sep 2023 20:29:54 +0000
Message-ID: <257229.rc1336357977@nixpkgs.nixlore.dev>
In-Reply-To: <257229.rc1336311581@nixpkgs.nixlore.dev>
References: <257229@nixpkgs.nixlore.dev> <257229.rc1336311581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257229#discussion_r1336357977
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -1527,6 +1517,7 @@ showPhaseFooter() {
>      local startTime="$2"
>      local endTime="$3"
>      local delta=$(( endTime - startTime ))
> +    echo "finished phase: $phase"

either we print in it always on the same line or on the same line when the time is above 30 seconds like now
