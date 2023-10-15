From: "samueltardieu" <samueltardieu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.imgtool: init at 1.10.0
Date: Sun, 15 Oct 2023 16:17:04 +0000
Message-ID: <258858.rc1359905529@nixpkgs.nixlore.dev>
In-Reply-To: <258858.rc1359079914@nixpkgs.nixlore.dev>
References: <258858@nixpkgs.nixlore.dev> <258858.rc1359079914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258858#discussion_r1359905529
X-GitHub-Login: samueltardieu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/imgtool/default.nix b/pkgs/development/python-modules/imgtool/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    intelhex
> +  ];
> +
> +  pythonImportsCheck = [
> +    "imgtool"
> +  ];
> +
> +  doCheck = false;

In fact `doCheck = false` doesn't seem to be needed. I couldn't find how to explicitely run the tests though in the NixOS docs.
