From: "doriath" <doriath@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grpc_cli: init at 1.46.6
Date: Fri, 10 Feb 2023 08:04:32 +0000
Message-ID: <212165.rc1102405710@nixpkgs.nixlore.dev>
In-Reply-To: <212165.rc1102159982@nixpkgs.nixlore.dev>
References: <212165@nixpkgs.nixlore.dev> <212165.rc1102159982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212165#discussion_r1102405710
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
> +    platforms = [ "x86_64-linux" "x86_64-darwin" ];

Indeed, x86 and aarch on linux worked, and removed the darwin one. Thank you!.
