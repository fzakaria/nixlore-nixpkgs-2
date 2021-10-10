From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] soco-cli: init at 0.4.21
Date: Sun, 10 Oct 2021 10:25:13 +0000
Message-ID: <139649.rc725615583@nixpkgs.nixlore.dev>
In-Reply-To: <139649.patch.7f13f6b39738@nixpkgs.nixlore.dev>
References: <139649@nixpkgs.nixlore.dev> <139649.patch.7f13f6b39738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139649#discussion_r725615583
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/soco-cli/default.nix b/pkgs/tools/audio/soco-cli/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  propagatedBuildInputs = with python3Packages; [
> +    soco
> +    tabulate
> +    rangehttpserver
> +    fastapi
> +    uvicorn
> +  ];
> +

Could you please check if we can run the [tests](https://github.com/avantrec/soco-cli/tree/master/tests)?
