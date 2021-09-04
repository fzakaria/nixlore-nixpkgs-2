From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.stestr: init 3.2.0
Date: Sat, 04 Sep 2021 00:18:09 +0000
Message-ID: <136470.rc702206628@nixpkgs.nixlore.dev>
In-Reply-To: <136470.rc702205646@nixpkgs.nixlore.dev>
References: <136470@nixpkgs.nixlore.dev> <136470.rc702205646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136470#discussion_r702206628
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/stestr/tests.nix b/pkgs/development/python-modules/stestr/tests.nix
> @@ -0,0 +1,27 @@
> [...]
> +    # openstack-hacking # To be enabled after `openstack-hacking` is merged.
> +    sphinx
> +  ];
> +
> +  # checkPhase = ''
> +  #   stestr
> +  # '';
> +}

Enabling is less work than typing it all. It acts as a placeholder. I'm trying to port OpenStack and currently I'm upstreaming parts. As I get parts in place I will be enabling tests. The other option I had was to make a huge PR. But there was also a huge PR that failed. I prefer leaving soon to be enabled parts around, commented, if you don't mind. It has proved useful.
