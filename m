From: "doriath" <doriath@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grpc_cli: init at 1.46.6
Date: Sun, 12 Feb 2023 08:56:20 +0000
Message-ID: <212165.rc1103760763@nixpkgs.nixlore.dev>
In-Reply-To: <212165.rc1103541115@nixpkgs.nixlore.dev>
References: <212165@nixpkgs.nixlore.dev> <212165.rc1103541115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212165#discussion_r1103760763
X-GitHub-Login: doriath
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

Unfortunately it seems that aarch64-linux fails. Will keep `platforms = [ "x86_64-linux" ];` that works.
