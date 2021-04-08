From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] watson: 1.10.0 -> 2.0.0
Date: Thu, 08 Apr 2021 11:12:12 +0000
Message-ID: <116831.rc609582203@nixpkgs.nixlore.dev>
In-Reply-To: <116831.patch.95794c43d96e@nixpkgs.nixlore.dev>
References: <116831@nixpkgs.nixlore.dev> <116831.patch.95794c43d96e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116831#discussion_r609582203
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/arrow/1.nix b/pkgs/development/python-modules/arrow/1.nix
> @@ -0,0 +1,41 @@
> [...]
> +    pytestcov
> +    pytest-mock
> +    pytz
> +    simplejson
> +    sphinx
> +  ];
> +
> +  # ParserError: Could not parse timezone expression "America/Nuuk"

This maybe requires to fix paths to the tzdata file. Can you check that it works as indented at runtime?
