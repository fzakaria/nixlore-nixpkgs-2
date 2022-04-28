From: "binsky08" <binsky08@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.sjcl: init at 0.2.1
Date: Thu, 28 Apr 2022 19:25:31 +0000
Message-ID: <167951.rc861242536@nixpkgs.nixlore.dev>
In-Reply-To: <167951.rc856492640@nixpkgs.nixlore.dev>
References: <167951@nixpkgs.nixlore.dev> <167951.rc856492640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167951#discussion_r861242536
X-GitHub-Login: binsky08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sjcl/default.nix b/pkgs/development/python-modules/sjcl/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "sjcl";
> +  version = "0.2.1";
> +
> +  format = "pyproject";
> +  disabled = pythonOlder "3.5";

removed with [e119b23](https://github.com/NixOS/nixpkgs/pull/167951/commits/e119b230877703a025cd50aa9b317f686ab46dd6)
