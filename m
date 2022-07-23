From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] alire: init at 1.3-dev
Date: Sat, 23 Jul 2022 05:29:11 +0000
Message-ID: <182418.rc928081001@nixpkgs.nixlore.dev>
In-Reply-To: <182418.patch.93d11e5167a4@nixpkgs.nixlore.dev>
References: <182418@nixpkgs.nixlore.dev> <182418.patch.93d11e5167a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182418#discussion_r928081001
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/alire/default.nix b/pkgs/development/tools/alire/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/alire-project/alire";
> +    description = "Ada LIbrary REpository";
> +    license = licenses.gpl3;
> +    maintainers = with maintainers; [ ethindp ];

Sorry for repeating, please add the platforms.
It seems to be limited to linux due to dependencies.
