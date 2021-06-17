From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.doorbirdpy: init at 2.1.0
Date: Thu, 17 Jun 2021 15:14:13 +0000
Message-ID: <127205.rc653662240@nixpkgs.nixlore.dev>
In-Reply-To: <127205.rc653643872@nixpkgs.nixlore.dev>
References: <127205@nixpkgs.nixlore.dev> <127205.rc653643872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127205#discussion_r653662240
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/doorbirdpy/default.nix b/pkgs/development/python-modules/doorbirdpy/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  # no tests on PyPI, no tags on GitLab
> +  doCheck = false;
> +
> +  pythonImportsCheck = [ "doorbirdpy" ];
> +
> +  meta = with lib; {
> +    description = "Python wrapper for the DoorBird LAN API v0.21";

The README and setup.py say 0.21, but I'll remove it.
