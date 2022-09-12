From: "hall" <hall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] giara: 1.0 -> 1.0.1
Date: Mon, 12 Sep 2022 22:38:47 +0000
Message-ID: <189743.rc968991129@nixpkgs.nixlore.dev>
In-Reply-To: <189743.rc968850931@nixpkgs.nixlore.dev>
References: <189743@nixpkgs.nixlore.dev> <189743.rc968850931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189743#discussion_r968991129
X-GitHub-Login: hall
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

Thanks! Must've been looking at the wrong channel. Reverted.
