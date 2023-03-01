From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tbb: Split into tbb_2020_3 and tbb_2021_8
Date: Wed, 01 Mar 2023 06:51:26 +0000
Message-ID: <217585.rc1121231197@nixpkgs.nixlore.dev>
In-Reply-To: <217585.rc1121210188@nixpkgs.nixlore.dev>
References: <217585@nixpkgs.nixlore.dev> <217585.rc1121210188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217585#discussion_r1121231197
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tbb/default.nix b/pkgs/development/libraries/tbb/default.nix
> @@ -101,6 +63,6 @@ stdenv.mkDerivation rec {
>        details and threading mechanisms for scalability and performance.
>      '';
>      platforms = platforms.unix;
> -    maintainers = with maintainers; [ thoughtpolice ];
> +    maintainers = with maintainers; [ thoughtpolice tmarkus ];

@hesiod initially started this effort (https://github.com/NixOS/nixpkgs/pull/215689) and i wanted to help to fix the build and it escalated at bit. At this point i might be qualified to maintain it, but i already maintain too many packages!
