From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] peering-manager: init
Date: Fri, 14 Jul 2023 05:43:56 +0000
Message-ID: <202159.rc1263315757@nixpkgs.nixlore.dev>
In-Reply-To: <202159.rc1263074549@nixpkgs.nixlore.dev>
References: <202159@nixpkgs.nixlore.dev> <202159.rc1263074549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202159#discussion_r1263315757
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/peering-manager/default.nix b/pkgs/servers/web-apps/peering-manager/default.nix
> @@ -0,0 +1,100 @@
> [...]
> +    # PYTHONPATH of all dependencies used by the package
> +    python = py;
> +    pythonPath = py.pkgs.makePythonPath propagatedBuildInputs;
> +
> +    tests = {
> +      inherit (nixosTests) peering-manager;
> +    };
> +  };

this is the same as what dotlambda commented two days ago, and is fixed by #243102, which you reviewed
