From: "pmeiyu" <pmeiyu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pymusic-dl: init at 3.0.1
Date: Wed, 05 Jan 2022 09:14:07 +0000
Message-ID: <153564.rc778656474@nixpkgs.nixlore.dev>
In-Reply-To: <153564.rc778604457@nixpkgs.nixlore.dev>
References: <153564@nixpkgs.nixlore.dev> <153564.rc778604457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153564#discussion_r778656474
X-GitHub-Login: pmeiyu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymusic-dl/default.nix b/pkgs/development/python-modules/pymusic-dl/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    click
> +    prettytable
> +    pycryptodome
> +    requests
> +  ];
> +
> +  checkInputs = [
> +    pytest

Yes. `pytestCheckHook` works.
