From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mip: init at 1.14.1
Date: Sat, 03 Dec 2022 15:06:49 +0000
Message-ID: <197222.rc1038789719@nixpkgs.nixlore.dev>
In-Reply-To: <197222.r1203479704@nixpkgs.nixlore.dev>
References: <197222@nixpkgs.nixlore.dev> <197222.r1203479704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197222#discussion_r1038789719
X-GitHub-Login: RaitoBezarius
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

Could that be only a `substituteInPlace` rather than a proper patch?
