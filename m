From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pivx: 4.0.2 -> 4.1.1
Date: Mon, 06 Jul 2020 13:11:36 +0000
Message-ID: <90313.rc450209764@nixpkgs.nixlore.dev>
In-Reply-To: <90313.rc449932171@nixpkgs.nixlore.dev>
References: <90313@nixpkgs.nixlore.dev> <90313.rc449932171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90313#discussion_r450209764
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/pivx.nix b/pkgs/applications/blockchains/pivx.nix
> @@ -56,9 +55,5 @@ stdenv.mkDerivation rec {
>      homepage = "https://www.dash.org";
>      maintainers = with maintainers; [ wucke13 ];
>      platforms = platforms.unix;
> -    # TODO
> -    # upstream doesn't support newer openssl versions
> -    # https://github.com/PIVX-Project/PIVX/issues/748
> -    # openssl_1_0_2 should be replaced with openssl ASAP

Finally, yes. This was a really bad situation...
