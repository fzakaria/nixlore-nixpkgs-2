From: "naveen521kk" <naveen521kk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] manim: remove old manim(lib) package and init at 0.15.2
Date: Fri, 28 May 2021 14:46:46 +0000
Message-ID: <120479.rc641607959@nixpkgs.nixlore.dev>
In-Reply-To: <120479@nixpkgs.nixlore.dev>
References: <120479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120479#discussion_r641607959
X-GitHub-Login: naveen521kk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/manim-community/default.nix b/pkgs/applications/video/manim-community/default.nix
> @@ -0,0 +1,141 @@
> [...]
> +, fetchPypi
> +
> +, buildPythonApplication
> +, pythonOlder
> +
> +, cairo
> +, ffmpeg_4
> +, sox

if you are packing `v0.6.0`+, sox isn't required. https://docs.manim.community/en/stable/changelog/0.6.0-changelog.html#breaking-changes
