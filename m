From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyfetch: init at 1.1.2
Date: Tue, 26 Jul 2022 10:20:29 +0000
Message-ID: <182944.rc929789269@nixpkgs.nixlore.dev>
In-Reply-To: <182944.patch.ec00575864be@nixpkgs.nixlore.dev>
References: <182944@nixpkgs.nixlore.dev> <182944.patch.ec00575864be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182944#discussion_r929789269
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/hyfetch/default.nix b/pkgs/tools/misc/hyfetch/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = with python3Packages; [
> +    typing-extensions
> +    setuptools
> +  ];
> +
> +  doCheck = false;

The tests pass if you remove the numpy-importing one. Not a huge deal in this case, but it's possible to correct if you want.
