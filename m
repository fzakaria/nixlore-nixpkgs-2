From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.stestr: init 3.2.0
Date: Sat, 04 Sep 2021 15:53:55 +0000
Message-ID: <136470.rc702299491@nixpkgs.nixlore.dev>
In-Reply-To: <136470.rc702205646@nixpkgs.nixlore.dev>
References: <136470@nixpkgs.nixlore.dev> <136470.rc702205646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136470#discussion_r702299491
X-GitHub-Login: risicle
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

Have you considered tracking your OpenStack work as a project? https://github.com/NixOS/nixpkgs/projects
