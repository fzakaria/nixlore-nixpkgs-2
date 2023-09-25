From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fit-trackee: init at 0.7.15
Date: Mon, 25 Sep 2023 09:47:25 +0000
Message-ID: <227869.rc1335653268@nixpkgs.nixlore.dev>
In-Reply-To: <227869@nixpkgs.nixlore.dev>
References: <227869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227869#discussion_r1335653268
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-dramatiq/disable_coverage.patch b/pkgs/development/python-modules/flask-dramatiq/disable_coverage.patch
> @@ -0,0 +1,8 @@
> +diff --git a/tests/unit/pytest.ini b/tests/unit/pytest.ini
> +index f44878b..9ad04fd 100644
> +--- a/tests/unit/pytest.ini
> ++++ b/tests/unit/pytest.ini
> +@@ -1,2 +1,2 @@
> + [pytest]
> +-addopts = -vvv --strict --showlocals --cov=flask_dramatiq --cov-report=term-missing
> ++addopts = -vvv --strict --showlocals

same here
