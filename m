From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.swspotify: init at 1.2.1, swaglyrics: init at 1.2.2
Date: Tue, 06 Oct 2020 17:16:13 +0000
Message-ID: <96051.rc500465301@nixpkgs.nixlore.dev>
In-Reply-To: <96051@nixpkgs.nixlore.dev>
References: <96051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96051#discussion_r500465301
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/swaglyrics/skip_network_test.patch b/pkgs/tools/misc/swaglyrics/skip_network_test.patch
> @@ -0,0 +1,36 @@
> [...]
> +index 91964eb..36989cf 100644
> +--- a/tests/test_tab.py
> ++++ b/tests/test_tab.py
> +@@ -4,6 +4,7 @@ Contains unit tests for tab.py
> + import flask_testing
> + from SwSpotify import SpotifyNotRunning
> + from mock import patch
> ++import unittest

This patch should be unnecessary with my other comment
