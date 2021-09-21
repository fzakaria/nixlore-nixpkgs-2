From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pipe-viewer: init at 0.1.4
Date: Tue, 21 Sep 2021 14:38:37 +0000
Message-ID: <136119.rc713109492@nixpkgs.nixlore.dev>
In-Reply-To: <136119.rc712934886@nixpkgs.nixlore.dev>
References: <136119@nixpkgs.nixlore.dev> <136119.rc712934886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136119#discussion_r713109492
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/pipe-viewer/default.nix b/pkgs/applications/video/pipe-viewer/default.nix
> @@ -0,0 +1,95 @@
> [...]
> +, LWPUserAgentCached
> +, Memoize
> +, PathTools
> +, ScalarListUtils
> +, TermReadLineGnu
> +, TestPod
> +, TextParsewords
> +, UnicodeLineBreak

@zakame, I've done that, except for `Gtk3` because it fails `wrapGAppsHook`.
