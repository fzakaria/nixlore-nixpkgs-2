From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] peering-manager: init
Date: Thu, 13 Jul 2023 21:35:55 +0000
Message-ID: <202159.rc1263074549@nixpkgs.nixlore.dev>
In-Reply-To: <202159.patch.cd0871b5a3b0@nixpkgs.nixlore.dev>
References: <202159@nixpkgs.nixlore.dev> <202159.patch.cd0871b5a3b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202159#discussion_r1263074549
X-GitHub-Login: SuperSandro2000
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

either I can't find it or meta is missing
