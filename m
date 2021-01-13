From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.faker: 4.18.0 -> 5.5.1
Date: Wed, 13 Jan 2021 13:07:05 +0000
Message-ID: <109269.rc556505947@nixpkgs.nixlore.dev>
In-Reply-To: <109269.patch.6e31a9a2d0e4@nixpkgs.nixlore.dev>
References: <109269@nixpkgs.nixlore.dev> <109269.patch.6e31a9a2d0e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109269#discussion_r556505947
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/faker/default.nix b/pkgs/development/python-modules/faker/default.nix
> @@ -1,59 +1,45 @@
> [...]
> -  ]
> -  ++ lib.optionals (pythonOlder "3.3") [ mock ]
> -  ++ lib.optionals (pythonOlder "3.0") [ more-itertools ];
> +  ];
>  
>    # avoid tests which import random2, an abandoned library
>    pytestFlagsArray = [
>      "--ignore=tests/providers/test_ssn.py"

Did you check if this still applies?
