From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Feature/add ring doorbell
Date: Wed, 24 Feb 2021 19:31:29 +0000
Message-ID: <114181.rc582242767@nixpkgs.nixlore.dev>
In-Reply-To: <114181.rc581481502@nixpkgs.nixlore.dev>
References: <114181@nixpkgs.nixlore.dev> <114181.rc581481502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114181#discussion_r582242767
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ring_doorbell/default.nix b/pkgs/development/python-modules/ring_doorbell/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [ "ring_doorbell" ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/tchellomello/python-ring-doorbell";
> +    description = "A Python library to communicate with Ring Door Bell (https://ring.com/)";
> +    license = licenses.lgpl2;

You should file an upstream pull request to fix that.
