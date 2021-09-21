From: "zakame" <zakame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pipe-viewer: init at 0.1.4
Date: Tue, 21 Sep 2021 11:10:08 +0000
Message-ID: <136119.rc712934886@nixpkgs.nixlore.dev>
In-Reply-To: <136119.patch.6b960506f789@nixpkgs.nixlore.dev>
References: <136119@nixpkgs.nixlore.dev> <136119.patch.6b960506f789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136119#discussion_r712934886
X-GitHub-Login: zakame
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

Maybe we can use a `perl.withPackages()` environment for this?  Is there a requirement for pipe-viewer to require these Perl packages directly on the user environment?
