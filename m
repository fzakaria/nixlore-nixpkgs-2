From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python-keystoneclient: Init at 4.1.0 (+ all openstack dependencies)
Date: Thu, 03 Sep 2020 19:38:17 +0000
Message-ID: <96624.rc483211075@nixpkgs.nixlore.dev>
In-Reply-To: <96624.patch.0db32eaa1d7c@nixpkgs.nixlore.dev>
References: <96624@nixpkgs.nixlore.dev> <96624.patch.0db32eaa1d7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96624#discussion_r483211075
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/os-service-types/default.nix b/pkgs/development/python-modules/os-service-types/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +    pbr_5_5_0
> +    reno
> +    tox
> +  ];
> +
> +  checkPhase = ''
> +    export UPPER_CONSTRAINTS_FILE="${upper-constraints}"
> +    tox

I would remove tox, and just do the test suite
