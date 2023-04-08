From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.mmcv: init at 1.7.1
Date: Sat, 08 Apr 2023 23:18:52 +0000
Message-ID: <219815.rc1161168828@nixpkgs.nixlore.dev>
In-Reply-To: <219815.rc1145929027@nixpkgs.nixlore.dev>
References: <219815@nixpkgs.nixlore.dev> <219815.rc1145929027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219815#discussion_r1161168828
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mmcv/default.nix b/pkgs/development/python-modules/mmcv/default.nix
> @@ -0,0 +1,92 @@
> [...]
> +  version = "1.7.0";
> +  format = "setuptools";
> +
> +  disabled = pythonOlder "3.6";
> +
> +  src = fetchFromGitHub {
> +    owner = "open-mmlab";
> +    repo = pname;

that pname matches the repository name is just coincidence and pname should not be substituted wherever possible.
