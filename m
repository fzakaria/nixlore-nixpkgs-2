From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.stestr: init 3.2.0
Date: Sat, 04 Sep 2021 00:11:32 +0000
Message-ID: <136470.rc702205646@nixpkgs.nixlore.dev>
In-Reply-To: <136470@nixpkgs.nixlore.dev>
References: <136470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136470#discussion_r702205646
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

Admirable that you've done this, but until the other package has been merged, this is probably better left out. You'd need another PR or commit to come back and enable these tests anyway. You could just add them then.
