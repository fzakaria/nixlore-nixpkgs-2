From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.doorbirdpy: init at 2.1.0
Date: Thu, 17 Jun 2021 14:54:04 +0000
Message-ID: <127205.rc653643872@nixpkgs.nixlore.dev>
In-Reply-To: <127205.patch.704c1e57085c@nixpkgs.nixlore.dev>
References: <127205@nixpkgs.nixlore.dev> <127205.patch.704c1e57085c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127205#discussion_r653643872
X-GitHub-Login: fabaff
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

I think that it doesn't make sense to add the API version to the description.

The [documentation](https://www.doorbird.com/downloads/api_lan.pdf) says "Revision: 0.29".
