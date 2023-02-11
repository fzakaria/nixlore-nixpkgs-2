From: "doriath" <doriath@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grpc_cli: init at 1.46.6
Date: Sat, 11 Feb 2023 21:57:33 +0000
Message-ID: <212165.rc1103702287@nixpkgs.nixlore.dev>
In-Reply-To: <212165.rc1103541115@nixpkgs.nixlore.dev>
References: <212165@nixpkgs.nixlore.dev> <212165.rc1103541115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212165#discussion_r1103702287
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

Thank you, did not know that platforms.linux could be used. Is there a way to test / simulate other platforms (to debug the issue and try to fix them in followup PR?)
