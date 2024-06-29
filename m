From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cerebro: init at 0.11.0
Date: Sat, 29 Jun 2024 03:50:33 +0000
Message-ID: <221238.rc1659516385@nixpkgs.nixlore.dev>
In-Reply-To: <221238.rc1659515949@nixpkgs.nixlore.dev>
References: <221238@nixpkgs.nixlore.dev> <221238.rc1659515949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221238#discussion_r1659516385
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/cerebro/default.nix b/pkgs/applications/misc/cerebro/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +
> +  meta = with lib; {
> +    homepage = "https://www.cerebroapp.com/";
> +    description = "An open-source launcher to improve your productivity and efficiency";
> +    platforms = [ "x86_64-linux" ];
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ kylesferrazza ];
> +    sourceProvenance = with sourceTypes; [ binaryNativeCode ];

also, please set `meta.mainProgram`
