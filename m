From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.json-schema-for-humans: 0.27.1 -> 0.31.0
Date: Sun, 07 Mar 2021 08:19:23 +0000
Message-ID: <115114.rc588992392@nixpkgs.nixlore.dev>
In-Reply-To: <115114.rc588962608@nixpkgs.nixlore.dev>
References: <115114@nixpkgs.nixlore.dev> <115114.rc588962608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115114#discussion_r588992392
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/google-cloud-datastore/default.nix b/pkgs/development/python-modules/google-cloud-datastore/default.nix
> @@ -3,30 +3,44 @@
> [...]
> +    pytest-asyncio
> +  ];
>  
>    preCheck = ''
>      # directory shadows imports
>      rm -r google
> +    ls
> +    echo "------------------------------------------*************************************"

Yes, that file shouldn't be part of the PR. Thanks for checking.
