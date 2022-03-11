From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pianotrans: init at 1.0
Date: Fri, 11 Mar 2022 13:24:09 +0000
Message-ID: <163568.rc824708817@nixpkgs.nixlore.dev>
In-Reply-To: <163568.patch.1b460f28fcf0@nixpkgs.nixlore.dev>
References: <163568@nixpkgs.nixlore.dev> <163568.patch.1b460f28fcf0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163568#discussion_r824708817
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torchlibrosa/default.nix b/pkgs/development/python-modules/torchlibrosa/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    (fetchpatch {
> +      url = "https://github.com/qiuqiangkong/torchlibrosa/commit/eec7e7559a47d0ef0017322aee29a31dad0572d5.patch";
> +      sha256 = "sha256-c1x3MA14Plm7+lVuqiuLWgSY6FW615qnKbcWAfbrcas=";
> +    })
> +  ];
> +
> +  # Project has no tests
> +  doCheck = false;

Missing pythonImportsCheck.
