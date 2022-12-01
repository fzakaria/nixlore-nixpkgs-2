From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.gradio: init at 3.20.1
Date: Thu, 01 Dec 2022 13:10:50 +0000
Message-ID: <187032.rc1037089471@nixpkgs.nixlore.dev>
In-Reply-To: <187032.rc1036233630@nixpkgs.nixlore.dev>
References: <187032@nixpkgs.nixlore.dev> <187032.rc1036233630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187032#discussion_r1037089471
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hatch-requirements-txt/default.nix b/pkgs/development/python-modules/hatch-requirements-txt/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [
> +    hatchling
> +  ];
> +
> +  pythonImportsCheck = [
> +    (builtins.replaceStrings ["-"] ["_"] pname)

For sake of consistency I'd rather pick one of the two suggested fixes than to do two different things. Which one do you prefer?
