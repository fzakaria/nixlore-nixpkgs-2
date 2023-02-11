From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grpc_cli: init at 1.46.6
Date: Sat, 11 Feb 2023 06:20:27 +0000
Message-ID: <212165.rc1103541115@nixpkgs.nixlore.dev>
In-Reply-To: <212165.patch.8d994b64902a@nixpkgs.nixlore.dev>
References: <212165@nixpkgs.nixlore.dev> <212165.patch.8d994b64902a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212165#discussion_r1103541115
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/grpc_cli/default.nix b/pkgs/tools/networking/grpc_cli/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    runHook postInstall
> +  '';
> +  meta = with lib; {
> +    description = "The command line tool for interacting with grpc services.";
> +    homepage = "https://github.com/grpc/grpc";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ doriath ];
> +    platforms = [ "x86_64-linux" "aarch64-darwin" ];

typo? darwin is still here. You can use platforms.linux to denote all linux platforms.
