From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] anki: 2.1.15 -> 2.1.60
Date: Thu, 16 Mar 2023 12:52:26 +0000
Message-ID: <221229.rc1138610963@nixpkgs.nixlore.dev>
In-Reply-To: <221229.rc1138606300@nixpkgs.nixlore.dev>
References: <221229@nixpkgs.nixlore.dev> <221229.rc1138606300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221229#discussion_r1138610963
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/anki/default.nix b/pkgs/games/anki/default.nix
> @@ -52,8 +53,6 @@ let
>      buildAndTestSubdir = "build/runner";
>  
>      nativeBuildInputs = [ pkg-config ];
> -
> -    doCheck = false;

It was erroring out originally, and I forgot to go back and fix it before marking the pr ready, sorry!

I was fixing that up locally already, and just pushed a second commit which fixes all the checks, apologies for not doing that before asking for review
