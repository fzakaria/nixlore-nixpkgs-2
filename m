From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-youtube: init at 0.9.0
Date: Sun, 16 Jul 2023 22:47:17 +0000
Message-ID: <242567.rc1264758535@nixpkgs.nixlore.dev>
In-Reply-To: <242567.rc1264754772@nixpkgs.nixlore.dev>
References: <242567@nixpkgs.nixlore.dev> <242567.rc1264754772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242567#discussion_r1264758535
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-youtube/default.nix b/pkgs/development/python-modules/python-youtube/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +    pytest-cov
> +  ];
> +
> +  disabledTests = [
> +    # On both tests, upstream compares a string to an integer
> +
> +    /*
> +      python3.10-python-youtube> >       self.assertEqual(m.viewCount, "160361638")

https://github.com/sns-sdks/python-youtube/pull/160
