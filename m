From: "mbalatsko" <mbalatsko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Package.celery-singleton: enable redis tests
Date: Wed, 04 Oct 2023 19:56:11 +0000
Message-ID: <259045.rc1346390482@nixpkgs.nixlore.dev>
In-Reply-To: <259045.rc1346375036@nixpkgs.nixlore.dev>
References: <259045@nixpkgs.nixlore.dev> <259045.rc1346375036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259045#discussion_r1346390482
X-GitHub-Login: mbalatsko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/celery-singleton/default.nix b/pkgs/development/python-modules/celery-singleton/default.nix
> @@ -1,4 +1,5 @@
>  { lib
> +, pkgs

Ok, got it, and it is ok to reference `pkgs` there?
