From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.wxPython_4_0: build on darwin
Date: Fri, 27 Nov 2020 06:52:27 +0000
Message-ID: <97101.rc531411445@nixpkgs.nixlore.dev>
In-Reply-To: <97101.rc510545441@nixpkgs.nixlore.dev>
References: <97101@nixpkgs.nixlore.dev> <97101.rc510545441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97101#discussion_r531411445
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wxPython/4.0.nix b/pkgs/development/python-modules/wxPython/4.0.nix
> @@ -10,6 +10,9 @@
>  , doxygen
>  , ncurses
>  , wxGTK
> +, wxmac
> +, darwin

Thanks for the heads up, the comment seems to have slipped by me, sorry. Will fix this week.
