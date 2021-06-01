From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] plover.dev-with-plugins: init
Date: Tue, 01 Jun 2021 07:34:57 +0000
Message-ID: <119702.rc642854044@nixpkgs.nixlore.dev>
In-Reply-To: <119702.patch.b846d83ec2c6@nixpkgs.nixlore.dev>
References: <119702@nixpkgs.nixlore.dev> <119702.patch.b846d83ec2c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119702#discussion_r642854044
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/requests-futures/default.nix b/pkgs/development/python-modules/requests-futures/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +, fetchFromGitHub
> +, requests
> +, pythonOlder
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "requests-futures";
> +  version = "0.9.9-27-gf126048";

From where did you get the version number?
