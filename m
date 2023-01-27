From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] laspy: init at 2.3.0
Date: Fri, 27 Jan 2023 13:24:37 +0000
Message-ID: <212331.rc1088958449@nixpkgs.nixlore.dev>
In-Reply-To: <212331.rc1086333169@nixpkgs.nixlore.dev>
References: <212331@nixpkgs.nixlore.dev> <212331.rc1086333169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212331#discussion_r1088958449
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/laszip/default.nix b/pkgs/development/python-modules/laszip/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +    pytestCheckHook
> +  ];
> +
> +  preBuild = ''
> +    cd ..
> +  '';
> +
> +  doCheck = false;

Can you add a comment that there are no tests in that case.

Note the test runner sometimes simply can't find them, doesn't mean they don't exist.
