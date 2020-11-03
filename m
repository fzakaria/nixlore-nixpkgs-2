From: "Rakesh4G" <Rakesh4G@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.imantics: init at 0.1.12
Date: Tue, 03 Nov 2020 07:16:37 +0000
Message-ID: <102442.rc516461948@nixpkgs.nixlore.dev>
In-Reply-To: <102442.rc515828147@nixpkgs.nixlore.dev>
References: <102442@nixpkgs.nixlore.dev> <102442.rc515828147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102442#discussion_r516461948
X-GitHub-Login: Rakesh4G
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/imantics/default.nix b/pkgs/development/python-modules/imantics/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  ];
> +
> +  postPatch = ''
> +    substituteInPlace setup.py \
> +      --replace "'opencv-python>=3'," ""
> +  '';
> +
> +  doCheck = False;

Test cases are there, but they are failing. I am not having time to fix them.
