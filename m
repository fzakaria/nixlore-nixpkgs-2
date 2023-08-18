From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python311Packages.qpsolvers: init at 3.4.0
Date: Fri, 18 Aug 2023 15:37:28 +0000
Message-ID: <244532.rc1298595098@nixpkgs.nixlore.dev>
In-Reply-To: <244532.patch.d777a5bd0422@nixpkgs.nixlore.dev>
References: <244532@nixpkgs.nixlore.dev> <244532.patch.d777a5bd0422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244532#discussion_r1298595098
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/osqp/default.nix b/pkgs/development/python-modules/osqp/default.nix
> @@ -14,69 +14,31 @@
> [...]
> -    pytestCheckHook
> -  ];
> +  nativeCheckInputs = [ cvxopt pytestCheckHook ];
>  
> -  pythonImportsCheck = [
> -    "osqp"
> -  ];
> +  pythonImportsCheck = [ "osqp" ];

Would you please revert the formatting?
