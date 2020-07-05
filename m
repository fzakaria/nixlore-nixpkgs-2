From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jsoncpp: fix generated pkg-config file
Date: Sun, 05 Jul 2020 22:00:29 +0000
Message-ID: <92307.rc449923295@nixpkgs.nixlore.dev>
In-Reply-To: <92307.rc449910075@nixpkgs.nixlore.dev>
References: <92307@nixpkgs.nixlore.dev> <92307.rc449910075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92307#discussion_r449923295
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/jsoncpp/default.nix b/pkgs/development/libraries/jsoncpp/default.nix
> @@ -30,8 +30,14 @@ stdenv.mkDerivation rec {
>  
>    nativeBuildInputs = [ cmake python ];

I added it, but unfortunately it is not able to detect the error that this package had.
