From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doq: init at 0.9.1
Date: Fri, 14 Jul 2023 08:01:24 +0000
Message-ID: <242754.rc1263429506@nixpkgs.nixlore.dev>
In-Reply-To: <242754.patch.07919ff72154@nixpkgs.nixlore.dev>
References: <242754@nixpkgs.nixlore.dev> <242754.patch.07919ff72154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242754#discussion_r1263429506
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/doq/default.nix b/pkgs/development/tools/misc/doq/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    parameterized
> +    unittestCheckHook
> +  ];
> +
> +  pythonImportsCheck = [ "doq" ];
> +
> +  meta = with lib; {
> +    description = "Docstring generator";

The description is definitely too succinct.
