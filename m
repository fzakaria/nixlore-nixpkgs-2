From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fit-trackee: init at 0.7.15
Date: Mon, 25 Sep 2023 09:47:30 +0000
Message-ID: <227869.rc1335653378@nixpkgs.nixlore.dev>
In-Reply-To: <227869@nixpkgs.nixlore.dev>
References: <227869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227869#discussion_r1335653378
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/watchdog-gevent/disable_coverage.patch b/pkgs/development/python-modules/watchdog-gevent/disable_coverage.patch
> @@ -0,0 +1,11 @@
> +diff --git a/setup.cfg b/setup.cfg
> +index db37395..3f7fffb 100644
> +--- a/setup.cfg
> ++++ b/setup.cfg
> +@@ -1,6 +1,5 @@
> + [tool:pytest]
> + testpaths = tests
> +-addopts = --cov watchdog_gevent --cov-report html

and here
