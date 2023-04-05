From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zrok: init at 0.3.4
Date: Wed, 05 Apr 2023 23:49:31 +0000
Message-ID: <221863.rc1159149040@nixpkgs.nixlore.dev>
In-Reply-To: <221863.rc1159144653@nixpkgs.nixlore.dev>
References: <221863@nixpkgs.nixlore.dev> <221863.rc1159144653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221863#discussion_r1159149040
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/zrok-bin/default.nix b/pkgs/tools/networking/zrok-bin/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    platforms = [ "x86_64-linux" ];
> +    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
> +    license = lib.licenses.apsl20;
> +  };
> +
> +  src = fetchzip {
> +    name = "zrok";
> +    url = "https://github.com/openziti/zrok/releases/download/v${version}/zrok_${version}_linux_amd64.tar.gz";

The web part is a pita.

If you want to give it a try https://github.com/bbigras/nixpkgs/commit/4df0a4cbcf874117d4385633a11cacb5ad6d0fd6
