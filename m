From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] func: init at 3.0.3568
Date: Tue, 13 Jul 2021 21:42:14 +0000
Message-ID: <130069.rc669130410@nixpkgs.nixlore.dev>
In-Reply-To: <130069.patch.e435736deeb2@nixpkgs.nixlore.dev>
References: <130069@nixpkgs.nixlore.dev> <130069.patch.e435736deeb2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130069#discussion_r669130410
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/azure-functions-core-tools/default.nix b/pkgs/development/tools/azure-functions-core-tools/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +  dontStrip = true;
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/Azure/azure-functions-core-tools";
> +    description = "Command line tools for Azure Functions";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ jshcmpbll ];
> +    platforms = [ "x86_64-linux" "i686-linux" ];

Why not just linux?
