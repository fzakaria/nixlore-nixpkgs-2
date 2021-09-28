From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python3-xcaplib: init at 2.0.1
Date: Tue, 28 Sep 2021 19:46:35 +0000
Message-ID: <139563.rc717909533@nixpkgs.nixlore.dev>
In-Reply-To: <139563.patch.d46bc8c173b8@nixpkgs.nixlore.dev>
References: <139563@nixpkgs.nixlore.dev> <139563.patch.d46bc8c173b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139563#discussion_r717909533
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python3-xcaplib/default.nix b/pkgs/development/python-modules/python3-xcaplib/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    owner = "AGProjects";
> +    repo = "python3-xcaplib";
> +    rev = version;
> +    sha256 = "sha256-tIHDkseFkLqrdXFPSemYfOMRRhNcqJxCgMSr2xkI/DA=";
> +  };
> +
> +  propagatedBuildInputs = [ lxml gevent python3-eventlib python3-application ];
> +

Could we have a `pythonImportsCheck` please?

(looks like the proper tests need an xcap server)
