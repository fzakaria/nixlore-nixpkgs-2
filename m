From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] OpenStack: init several clients
Date: Wed, 15 Sep 2021 12:50:40 +0000
Message-ID: <137838.rc709153272@nixpkgs.nixlore.dev>
In-Reply-To: <137838.patch.823d821679e4@nixpkgs.nixlore.dev>
References: <137838@nixpkgs.nixlore.dev> <137838.patch.823d821679e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137838#discussion_r709153272
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-manilaclient/default.nix b/pkgs/development/python-modules/python-manilaclient/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    simplejson
> +    Babel
> +    osc-lib
> +    python-keystoneclient
> +    debtcollector
> +  ];
> +
> +  doCheck = false;

Please add the comment about infinite recursion. It is not that important which package causes it in openstack.
