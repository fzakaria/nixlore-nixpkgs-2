From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.wsgiprox: init at 1.5.2
Date: Wed, 22 Sep 2021 12:35:58 +0000
Message-ID: <138929.rc713895480@nixpkgs.nixlore.dev>
In-Reply-To: <138929.patch.baa87c223357@nixpkgs.nixlore.dev>
References: <138929@nixpkgs.nixlore.dev> <138929.patch.baa87c223357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138929#discussion_r713895480
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wsgiprox/default.nix b/pkgs/development/python-modules/wsgiprox/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    six
> +    certauth
> +  ];
> +
> +  pythonImportsCheck = [ "wsgiprox" ];
> +
> +  # See https://github.com/webrecorder/wsgiprox/issues/6
> +  doCheck = false;

Can we run the tests which are passing?
