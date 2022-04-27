From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.aioslimproto: init at 1.0.1
Date: Wed, 27 Apr 2022 15:21:49 +0000
Message-ID: <170588.rc859934315@nixpkgs.nixlore.dev>
In-Reply-To: <170588.patch.bcb6ea858b2d@nixpkgs.nixlore.dev>
References: <170588@nixpkgs.nixlore.dev> <170588.patch.bcb6ea858b2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170588#discussion_r859934315
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aioslimproto/default.nix b/pkgs/development/python-modules/aioslimproto/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    owner = "home-assistant-libs";
> +    repo = pname;
> +    rev = version;
> +    hash = "sha256-kR2PG2eivBfqu67hXr8/RRvo5EzI75e8NmG15NPGo1E=";
> +  };
> +
> +  # Module has no tests
> +  doCheck = false;

Well, no but they are empty...

https://github.com/home-assistant-libs/aioslimproto/tree/main/tests
