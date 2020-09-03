From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python-keystoneclient: Init at 4.1.0 (+ all openstack dependencies)
Date: Thu, 03 Sep 2020 19:39:24 +0000
Message-ID: <96624.rc483211588@nixpkgs.nixlore.dev>
In-Reply-To: <96624.patch.7a8a060de60d@nixpkgs.nixlore.dev>
References: <96624@nixpkgs.nixlore.dev> <96624.patch.7a8a060de60d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96624#discussion_r483211588
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/oslo-i18n/default.nix b/pkgs/development/python-modules/oslo-i18n/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    name = "bandit-1.5.1";
> +    src = fetchPypi {
> +      pname = "bandit";
> +      version = "1.5.1";
> +      sha256 = "0k5sd4xgd6lp2ap1vd8nk5fabcdyw62cf9fmj791n7nyx77zl4wl";
> +    };
> +  });
> +in

shouldn't be allowed, see above
