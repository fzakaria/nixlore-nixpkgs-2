From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ns-3: v35 -> v39
Date: Mon, 10 Jul 2023 09:39:18 +0000
Message-ID: <242131.rc1257991206@nixpkgs.nixlore.dev>
In-Reply-To: <242131.patch.bf9706450b12@nixpkgs.nixlore.dev>
References: <242131@nixpkgs.nixlore.dev> <242131.patch.bf9706450b12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242131#discussion_r1257991206
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/networking/ns-3/default.nix b/pkgs/development/libraries/science/networking/ns-3/default.nix
> @@ -1,77 +1,109 @@
> [...]
> +    sha256 = "sha256-2d8xCCfxRpcCZgt7ne17F7cUo/wIxLyvjQs3izNUnmY=";
>    };
>  
> -  nativeBuildInputs = [ wafHook python ];
> +  nativeBuildInputs = [ breakpointHook cmake pkg-config pythonEnv ];
>  
> -  outputs = [ "out" ] ++ lib.optional pythonSupport "py";
> +  outputs = [ "out" ];

we can merge this but if you feel bored afterwards, ideally we would have the manual in a separate output xD
