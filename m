From: "traxys" <traxys@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sca2d: init at 0.2.0
Date: Sun, 09 Apr 2023 09:03:22 +0000
Message-ID: <223097.rc1161251447@nixpkgs.nixlore.dev>
In-Reply-To: <223097.rc1161174306@nixpkgs.nixlore.dev>
References: <223097@nixpkgs.nixlore.dev> <223097.rc1161174306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223097#discussion_r1161251447
X-GitHub-Login: traxys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/sca2d/default.nix b/pkgs/development/tools/sca2d/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +          disabledTestPaths = [ "tests/test_nearley/test_nearley.py" ];
> +        });
> +      };
> +    in
> +    python3.override {
> +      inherit packageOverrides;
> +      self = python;
> +    };

Fixed!
