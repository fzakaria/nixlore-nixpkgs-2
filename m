From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lv2: reduce closure
Date: Sun, 13 Feb 2022 19:15:08 +0000
Message-ID: <159875.rc805402707@nixpkgs.nixlore.dev>
In-Reply-To: <159875.rc805398960@nixpkgs.nixlore.dev>
References: <159875@nixpkgs.nixlore.dev> <159875.rc805398960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159875#discussion_r805402707
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/audio/lv2/default.nix b/pkgs/development/libraries/audio/lv2/default.nix
> @@ -9,8 +9,8 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-TokfvHRMBYVb6136gugisUkX3Wbpj4K4Iw29HHqy4F4=";
>    };
>  
> -  nativeBuildInputs = [ pkg-config wafHook ];
> -  buildInputs = [ gtk2 libsndfile python3 ];
> +  nativeBuildInputs = [ pkg-config wafHook python3 ];

also, dev output fixes a lot of issues, including the closure propagation
