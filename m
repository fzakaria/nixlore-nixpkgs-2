From: "michaelBelsanti" <michaelBelsanti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gradience: init at 0.4.1
Date: Tue, 08 Nov 2022 16:42:57 +0000
Message-ID: <189542.rc1016876444@nixpkgs.nixlore.dev>
In-Reply-To: <189542.rc1016875175@nixpkgs.nixlore.dev>
References: <189542@nixpkgs.nixlore.dev> <189542.rc1016875175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189542#discussion_r1016876444
X-GitHub-Login: michaelBelsanti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/material-color-utilities/default.nix b/pkgs/development/python-modules/material-color-utilities/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  version = "0.1.5";
> +
> +  src = python3Packages.fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-PG8C585wWViFRHve83z3b9NijHyV+iGY2BdMJpyVH64=";
> +  };
> +
> +  propagatedBuildInputs = with python3Packages; [

These should correct the nixpkgs-review error and matches other packages in python-modules.
