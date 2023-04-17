From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] truvari: 2.1.1 -> 4.0.0
Date: Mon, 17 Apr 2023 03:22:26 +0000
Message-ID: <225098.rc1168120315@nixpkgs.nixlore.dev>
In-Reply-To: <225098.rc1165005415@nixpkgs.nixlore.dev>
References: <225098@nixpkgs.nixlore.dev> <225098.rc1165005415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225098#discussion_r1168120315
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/truvari/default.nix b/pkgs/applications/science/biology/truvari/default.nix
> @@ -1,42 +1,69 @@
> [...]
> +
>    pythonImportsCheck = [ "truvari" ];
>  
> +  nativeCheckInputs = [
> +    htslib
> +  ] ++ (with python3Packages; [
> +    coverage
> +  ]);

Works without `anybadge` for me.
