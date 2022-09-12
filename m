From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] giara: 1.0 -> 1.0.1
Date: Mon, 12 Sep 2022 19:30:42 +0000
Message-ID: <189743.rc968850931@nixpkgs.nixlore.dev>
In-Reply-To: <189743.patch.ff8aa750ae88@nixpkgs.nixlore.dev>
References: <189743@nixpkgs.nixlore.dev> <189743.patch.ff8aa750ae88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189743#discussion_r968850931
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/giara/default.nix b/pkgs/applications/networking/giara/default.nix
> @@ -54,20 +55,10 @@ python3.pkgs.buildPythonApplication rec {
>      python-dateutil
>      praw
>      pillow
> -    mistune
> +    mistune_2_0

mistune_2_0 is only an alias to mistune, so you can revert this line change.
