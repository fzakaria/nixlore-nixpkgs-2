From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.installer: init at 0.3.0
Date: Mon, 17 Jan 2022 14:39:41 +0000
Message-ID: <155377.rc786066219@nixpkgs.nixlore.dev>
In-Reply-To: <155377.patch.9d35e94b0d9c@nixpkgs.nixlore.dev>
References: <155377@nixpkgs.nixlore.dev> <155377.patch.9d35e94b0d9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155377#discussion_r786066219
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/installer/default.nix b/pkgs/development/python-modules/installer/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    mock
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/pradyunsg/installer";
> +    description = "A low-level library for installing a Python package from a wheel distribution.";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ cpcloud ];

you can add me as maintainer here as well
https://github.com/NixOS/nixpkgs/pull/155371#discussion_r786060827
