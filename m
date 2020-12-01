From: "Rakesh4G" <Rakesh4G@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pycocotools: init at 2.0.0
Date: Tue, 01 Dec 2020 09:02:36 +0000
Message-ID: <90127.rc533181684@nixpkgs.nixlore.dev>
In-Reply-To: <90127.rc439550785@nixpkgs.nixlore.dev>
References: <90127@nixpkgs.nixlore.dev> <90127.rc439550785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90127#discussion_r533181684
X-GitHub-Login: Rakesh4G
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pycocotools/default.nix b/pkgs/development/python-modules/pycocotools/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    numpy
> +  ];
> +
> +  checkInputs = [
> +    pytest
> +    matplotlib
> +  ];
> +

added `pythonImportsCheck`
