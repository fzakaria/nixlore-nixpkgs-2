From: "snicket2100" <snicket2100@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pymodes: init at 2.11
Date: Sun, 10 Jul 2022 10:06:12 +0000
Message-ID: <180829.rc917371916@nixpkgs.nixlore.dev>
In-Reply-To: <180829.rc917267422@nixpkgs.nixlore.dev>
References: <180829@nixpkgs.nixlore.dev> <180829.rc917267422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180829#discussion_r917371916
X-GitHub-Login: snicket2100
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymodes/default.nix b/pkgs/development/python-modules/pymodes/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    inherit pname version;
> +    sha256 = "1r85scs99c87mqkjalw1wxzscnibyyvzdgyj6q8l0f8r5f2864c2";
> +  };
> +
> +  propagatedBuildInputs = [ numpy pyzmq ];
> +
> +  # No tests included
> +  doCheck = false;

Done.
