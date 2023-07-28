From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libplacebo: 4.208.0 -> 5.264.1
Date: Fri, 28 Jul 2023 15:15:29 +0000
Message-ID: <224795.rc1277687129@nixpkgs.nixlore.dev>
In-Reply-To: <224795.patch.18cc1ed2dc3b@nixpkgs.nixlore.dev>
References: <224795@nixpkgs.nixlore.dev> <224795.patch.18cc1ed2dc3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224795#discussion_r1277687129
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/glad2/default.nix b/pkgs/development/python-modules/glad2/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    hash = "sha256-7eFjn2nyugjx9JikCnB/NKYJ0k6y6g1sk2RomnmM99A=";
> +  };
> +
> +  propagatedBuildInputs = with python3.pkgs; [
> +    jinja2
> +  ];
> +
> +  pythonImportsCheck = [ "glad" ];

Also add `nativeCheckInputs` or set `doCheck = false`.
