From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] python39Packages.python-openstackclient: init at 5.6.0
Date: Sat, 11 Sep 2021 10:40:35 +0000
Message-ID: <137368.rc706596494@nixpkgs.nixlore.dev>
In-Reply-To: <137368.patch.02a5e643207a@nixpkgs.nixlore.dev>
References: <137368@nixpkgs.nixlore.dev> <137368.patch.02a5e643207a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137368#discussion_r706596494
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/stestr/default.nix b/pkgs/development/python-modules/stestr/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    future
> +    pbr
> +    subunit
> +    testtools
> +    voluptuous
> +  ];
> +
> +  doCheck = false;

I don't see the stestr tests being called anywhere. Is this deliberate?
