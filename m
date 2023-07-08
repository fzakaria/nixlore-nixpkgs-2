From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.orange3: init at 3.35.0
Date: Sat, 08 Jul 2023 17:55:53 +0000
Message-ID: <241537.rc1257322281@nixpkgs.nixlore.dev>
In-Reply-To: <241537.rc1253393363@nixpkgs.nixlore.dev>
References: <241537@nixpkgs.nixlore.dev> <241537.rc1253393363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241537#discussion_r1257322281
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/anyqt/default.nix b/pkgs/development/python-modules/anyqt/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  version = "0.2.0";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-S5IouRiibfL9zGHxNdtUitPDA25bx+Z7qBR+C2aDdjs=";
> +  };
> +
> +  doCheck = false; # TODO: xvfb stuff

I know those were broken and didn't worked on them yet
