From: "rprospero" <rprospero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.unittest-xml-reporting: enable tests, adopt
Date: Fri, 20 May 2022 14:50:27 +0000
Message-ID: <173587.rc878239955@nixpkgs.nixlore.dev>
In-Reply-To: <173587.patch.3d060814cb7c@nixpkgs.nixlore.dev>
References: <173587@nixpkgs.nixlore.dev> <173587.patch.3d060814cb7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173587#discussion_r878239955
X-GitHub-Login: rprospero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/unittest-xml-reporting/default.nix b/pkgs/development/python-modules/unittest-xml-reporting/default.nix
> @@ -1,26 +1,37 @@
> [...]
> +  disabled = pythonOlder "3.7";
> +
> +  src = fetchFromGitHub {
> +    owner = "xmlrunner";
> +    repo = "unittest-xml-reporting";
> +    rev = version;
> +    sha256 = "sha256-lOJ/+8CVJUXdIaZLLF5PpPkG0DzlNgo46kRZ1Xy7Ju0=";
> +  };

Pulling from GitHub is obviously better than what we had been doing
