From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] alire: init at 1.3-dev
Date: Sat, 23 Jul 2022 04:16:00 +0000
Message-ID: <182418.rc928075032@nixpkgs.nixlore.dev>
In-Reply-To: <182418.patch.93d11e5167a4@nixpkgs.nixlore.dev>
References: <182418@nixpkgs.nixlore.dev> <182418.patch.93d11e5167a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182418#discussion_r928075032
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/alire/default.nix b/pkgs/development/tools/alire/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    runHook preInstall
> +    gprinstall --mode=usage -P alr_env -p -r --prefix=$out
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/alire-project/alire";
> +    description = "ALIRE: Ada LIbrary REpository.";

Please remove `ALIRE:` and a period.

> Don’t include a period at the end. Don’t include newline characters. Capitalise the first character. For brevity, don’t repeat the name of package — just describe what it does.
https://nixos.org/manual/nixpkgs/unstable/#var-meta-description
