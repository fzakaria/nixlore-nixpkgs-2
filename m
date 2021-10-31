From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mailman related updates
Date: Sun, 31 Oct 2021 13:26:30 +0000
Message-ID: <142153.rc739811029@nixpkgs.nixlore.dev>
In-Reply-To: <142153.patch.4f163ad30795@nixpkgs.nixlore.dev>
References: <142153@nixpkgs.nixlore.dev> <142153.patch.4f163ad30795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142153#discussion_r739811029
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/falcon/default.nix b/pkgs/development/python-modules/falcon/default.nix
> @@ -1,28 +1,70 @@
> [...]
> +    uvicorn
> +  ];
>  
> -  # The travis build fails since the migration from multiprocessing to threading for hosting the API under test.
> -  # OSError: [Errno 98] Address already in use
> -  doCheck = false;
> +  disabledTestPaths = [
> +    # nuts not packaged

Can we package it instead?
