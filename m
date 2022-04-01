From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: print the time the phase took if it was longer than 30s
Date: Fri, 01 Apr 2022 21:43:14 +0000
Message-ID: <166827.rc840936431@nixpkgs.nixlore.dev>
In-Reply-To: <166827.rc840710101@nixpkgs.nixlore.dev>
References: <166827@nixpkgs.nixlore.dev> <166827.rc840710101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166827#discussion_r840936431
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -1305,6 +1305,26 @@ showPhaseHeader() {
>  }
>  
>  
> +showPhaseFooter() {
> +    function displaytime {

done
