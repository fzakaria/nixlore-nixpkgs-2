From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-arango: init at 7.5.1
Date: Thu, 06 Oct 2022 15:59:07 +0000
Message-ID: <193783.rc989228317@nixpkgs.nixlore.dev>
In-Reply-To: <193783.rc985017172@nixpkgs.nixlore.dev>
References: <193783@nixpkgs.nixlore.dev> <193783.rc985017172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193783#discussion_r989228317
X-GitHub-Login: WolfangAukang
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

As long as you can justify the reason these tests were disabled, then all good. There's not much to be done if the issue is the sandbox.
