From: "nessdoor" <nessdoor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mip: init at 1.14.1
Date: Sun, 04 Dec 2022 00:21:17 +0000
Message-ID: <197222.rc1038888341@nixpkgs.nixlore.dev>
In-Reply-To: <197222.rc1038789719@nixpkgs.nixlore.dev>
References: <197222@nixpkgs.nixlore.dev> <197222.rc1038789719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197222#discussion_r1038888341
X-GitHub-Login: nessdoor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mip/cffi-version.patch b/pkgs/development/python-modules/mip/cffi-version.patch
> @@ -0,0 +1,13 @@
> [...]
> +--- a/pyproject.toml
> ++++ b/pyproject.toml
> +@@ -32,7 +32,7 @@ classifiers = [
> + ]
> + dynamic = ["version"]
> + 
> +-dependencies = ["cffi==1.15.0"]
> ++dependencies = ["cffi==1.15.*"]

Most definitely. I was biased towards patches because of a previous pull request, but I guess patching a single line is... simply too much.

Will convert to a scripted substitution.
