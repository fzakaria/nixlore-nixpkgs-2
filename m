From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] lisp-modules: replace with an implementation based on github:uthar/nix-cl
Date: Thu, 02 Mar 2023 17:23:08 +0000
Message-ID: <218870.rc1123469091@nixpkgs.nixlore.dev>
In-Reply-To: <218870.rc1123396534@nixpkgs.nixlore.dev>
References: <218870@nixpkgs.nixlore.dev> <218870.rc1123396534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218870#discussion_r1123469091
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lisp-modules/COPYING b/pkgs/development/lisp-modules/COPYING
> @@ -0,0 +1,22 @@
> +Copyright 2021-2023 Kasper Gałkowski
> +
> +Redistribution and use in source and binary forms, with or without
> +modification, are permitted provided that the following conditions are met:

I think so. Nixpkgs has various pieces of code contributed for inclusion into the Nixpkgs under the current license, you are the sole author so you can choose to submit for inclusion under MIT license. And Nixpkgs license does refer to contributors as people coauthoring Nixpkgs, instead of listing specific people by name. I guess the end user will have a choice of taking your code from BSD2 upstream or from MIT downstream.

I was just against «put COPYING where it seems to cover a file that will be edited by people not listed in closed-list-of-people COPYING», and also a bit against having BSD2-licensed Nix expressions in MIT-licensed Nixpkgs.
