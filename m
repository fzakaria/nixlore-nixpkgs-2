From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] parsedmarc: Add package and NixOS module
Date: Fri, 23 Jul 2021 21:00:41 +0000
Message-ID: <125404.rc675863520@nixpkgs.nixlore.dev>
In-Reply-To: <125404.rc675711050@nixpkgs.nixlore.dev>
References: <125404@nixpkgs.nixlore.dev> <125404.rc675711050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125404#discussion_r675863520
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/parsedmarc/default.nix b/pkgs/development/python-modules/parsedmarc/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +    lxml
> +  ];
> +
> +  passthru = {
> +    inherit dashboard;
> +    tests = nixosTests.parsedmarc;
> +  };
> +

Added `pythonImportsCheck`, but `checkInputs` isn't needed since no tests are run.
