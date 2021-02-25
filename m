From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Feature/add ring doorbell
Date: Thu, 25 Feb 2021 14:50:50 +0000
Message-ID: <114181.rc582895219@nixpkgs.nixlore.dev>
In-Reply-To: <114181.patch.fe1a3630227c@nixpkgs.nixlore.dev>
References: <114181@nixpkgs.nixlore.dev> <114181.patch.fe1a3630227c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114181#discussion_r582895219
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ring-doorbell/default.nix b/pkgs/development/python-modules/ring-doorbell/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [ "ring_doorbell" ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/tchellomello/python-ring-doorbell";
> +    description = "A Python library to communicate with Ring Door Bell (https://ring.com/)";
> +    license = licenses.lgpl2Plus;

```suggestion
    license = licenses.lgpl3Plus;
```
