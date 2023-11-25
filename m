From: "danc86" <danc86@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] fontbakery: init at 0.10.40
Date: Sat, 25 Nov 2023 22:15:16 +0000
Message-ID: <228099.rc1405245921@nixpkgs.nixlore.dev>
In-Reply-To: <228099.rc1364495469@nixpkgs.nixlore.dev>
References: <228099@nixpkgs.nixlore.dev> <228099.rc1364495469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228099#discussion_r1405245921
X-GitHub-Login: danc86
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/glyphtools/default.nix b/pkgs/development/python-modules/glyphtools/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    hash = "sha256-PXwXHWMJbsi6ZtN+daaXAnlw3gV5DFAhyRxdBa7UP+M=";
> +  };
> +
> +  propagatedBuildInputs = [
> +    beziers
> +    glyphslib
> +    numpy
> +  ];

Yes, I got the tests passing on all these packages (except ones where I couldn't find any reasonable test suite to run). I'll add an explicit `doCheck = true` to make it clear there are tests.
