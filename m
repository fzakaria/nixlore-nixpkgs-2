From: "FedX-sudo" <FedX-sudo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aeskeyfind: init at 1.0
Date: Sun, 03 Apr 2022 12:25:42 +0000
Message-ID: <166420.rc841214908@nixpkgs.nixlore.dev>
In-Reply-To: <166420.rc841129735@nixpkgs.nixlore.dev>
References: <166420@nixpkgs.nixlore.dev> <166420.rc841129735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166420#discussion_r841214908
X-GitHub-Login: FedX-sudo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/aeskeyfind/default.nix b/pkgs/tools/security/aeskeyfind/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  };
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/bin
> +    cp aeskeyfind $out/bin
> +    runHook postInstall
> +  '';

I believe it is compiling with a makefile so no extra build steps are required to build. I will look into this more latter today.
