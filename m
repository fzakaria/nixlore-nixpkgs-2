From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.ical: 4.2.9 -> 4.5.0
Date: Fri, 17 Mar 2023 13:21:05 +0000
Message-ID: <221470.rc1140229723@nixpkgs.nixlore.dev>
In-Reply-To: <221470.patch.6618637a00fc@nixpkgs.nixlore.dev>
References: <221470@nixpkgs.nixlore.dev> <221470.patch.6618637a00fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221470#discussion_r1140229723
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ical/default.nix b/pkgs/development/python-modules/ical/default.nix
> @@ -44,6 +45,7 @@ buildPythonPackage rec {
>      pytest-benchmark
>      pytest-golden
>      pytestCheckHook
> +    pyyaml
>    ];
>  
>    # https://github.com/allenporter/ical/issues/136

Can this test be enabled again? Looks like it has been fixed in the latest release?
