From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fit-trackee: init at 0.7.15
Date: Mon, 25 Sep 2023 09:47:11 +0000
Message-ID: <227869.rc1335652985@nixpkgs.nixlore.dev>
In-Reply-To: <227869@nixpkgs.nixlore.dev>
References: <227869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227869#discussion_r1335652985
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dramatiq/disable_coverage_benchmarks.patch b/pkgs/development/python-modules/dramatiq/disable_coverage_benchmarks.patch
> @@ -0,0 +1,11 @@
> +diff --git a/setup.cfg b/setup.cfg
> +index d8fa758..234d841 100644
> +--- a/setup.cfg
> ++++ b/setup.cfg
> +@@ -1,6 +1,5 @@
> + [tool:pytest]
> + testpaths = tests
> +-addopts = --cov dramatiq --cov-report html --benchmark-autosave --benchmark-compare

Please use sed or similar to remove this to avoid having to rebase the patch in the future
