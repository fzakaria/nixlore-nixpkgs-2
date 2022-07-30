From: "mcwitt" <mcwitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.etils: init at 0.6.0
Date: Sat, 30 Jul 2022 17:10:35 +0000
Message-ID: <183052.rc933859065@nixpkgs.nixlore.dev>
In-Reply-To: <183052.rc933854785@nixpkgs.nixlore.dev>
References: <183052@nixpkgs.nixlore.dev> <183052.rc933854785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183052#discussion_r933859065
X-GitHub-Login: mcwitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/etils/skip-failing-tests.patch b/pkgs/development/python-modules/etils/skip-failing-tests.patch
> @@ -0,0 +1,56 @@
> +diff --git a/etils/edc/dataclass_utils_test.py b/etils/edc/dataclass_utils_test.py

Only because I wasn't aware of it, thanks for pointing it out. Updated to remove the patch in favor of `disabledTests`.
