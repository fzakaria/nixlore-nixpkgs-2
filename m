From: "jsoo1" <jsoo1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-arango: init at 7.5.1
Date: Wed, 05 Oct 2022 19:13:05 +0000
Message-ID: <193783.rc988258755@nixpkgs.nixlore.dev>
In-Reply-To: <193783.rc985017172@nixpkgs.nixlore.dev>
References: <193783@nixpkgs.nixlore.dev> <193783.rc985017172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193783#discussion_r988258755
X-GitHub-Login: jsoo1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-arango/default.nix b/pkgs/development/python-modules/python-arango/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  };
> +
> +  pythonImportsCheck = [ "arango" ];
> +
> +  nativeBuildInputs = [
> +    mock
> +    pytest
> +  ];

Thank you for the pointer! I am not a python expert, so that was very helpful. Patches with running tests underway...
