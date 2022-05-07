From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rofi-rbw : init at 0.5.0
Date: Sat, 07 May 2022 05:39:21 +0000
Message-ID: <171160.rc867307506@nixpkgs.nixlore.dev>
In-Reply-To: <171160.rc866626198@nixpkgs.nixlore.dev>
References: <171160@nixpkgs.nixlore.dev> <171160.rc866626198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171160#discussion_r867307506
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/rofi-rbw/default.nix b/pkgs/applications/misc/rofi-rbw/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    owner = "fdw";
> +    repo = "rofi-rbw";
> +    rev = "0.5.0";
> +    sha256 = "sha256-EU0rpBEiUB2/jlowq7Dr6r8iY002vWxNGoKlTP+ZyzQ=";
> +  };
> +
> +  propagatedBuildInputs = [ python3Packages.configargparse ];
> +

I haven't heard of `pythonImportChecks`.  Did you mean `pytestCheckHook` ? 
`pythonImportsCheck` checks, whether python can import the module from the environment.
`pytestCheckHook` runs the provided tests of the package (and fails, if no tests are provided)
