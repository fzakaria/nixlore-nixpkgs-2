From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxml2: use libiconv on Darwin
Date: Sun, 26 Sep 2021 00:42:17 +0000
Message-ID: <137870.rc716117221@nixpkgs.nixlore.dev>
In-Reply-To: <137870.rc710488323@nixpkgs.nixlore.dev>
References: <137870@nixpkgs.nixlore.dev> <137870.rc710488323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137870#discussion_r716117221
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -17759,6 +17759,7 @@ with pkgs;
>  
>    libxml2 = callPackage ../development/libraries/libxml2 {
>      python = python3;
> +    inherit (darwin) libiconv;

I noticed a couple days ago, that we should maybe update the definition of libiconv: https://github.com/NixOS/nixpkgs/pull/138545#discussion_r713755466

Maybe something we can tackle in a separate PR
