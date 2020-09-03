From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python-keystoneclient: Init at 4.1.0 (+ all openstack dependencies)
Date: Thu, 03 Sep 2020 19:39:11 +0000
Message-ID: <96624.rc483211506@nixpkgs.nixlore.dev>
In-Reply-To: <96624.patch.1bb591c445f3@nixpkgs.nixlore.dev>
References: <96624@nixpkgs.nixlore.dev> <96624.patch.1bb591c445f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96624#discussion_r483211506
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/oslo-config/default.nix b/pkgs/development/python-modules/oslo-config/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +    rfc3986
> +    stevedore
> +  ];
> +  checkInputs = [
> +    doc8
> +    fixtures
> +    oslo-i18n
> +    tox

I would just remove tox, and run the commands it was meant to run
