From: "ahldr" <ahldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] init nimbo at 0.2.4
Date: Tue, 04 May 2021 03:42:49 +0000
Message-ID: <121633.rc625491675@nixpkgs.nixlore.dev>
In-Reply-To: <121633.rc625426595@nixpkgs.nixlore.dev>
References: <121633@nixpkgs.nixlore.dev> <121633.rc625426595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121633#discussion_r625491675
X-GitHub-Login: ahldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nimbo/default.nix b/pkgs/development/python-modules/nimbo/default.nix
> @@ -0,0 +1,35 @@
> +{ lib, python3, fetchFromGitHub, awscli }:
> +python3.pkgs.buildPythonApplication rec {

I looked at how `black` did this and tried to copy it, d4ff11c9567cb2b131240d664fd1d52fe0154d83, sorry for getting this wrong twice
