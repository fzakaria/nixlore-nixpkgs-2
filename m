From: "kcalvinalvin" <kcalvinalvin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add btcpayserver
Date: Sat, 15 Aug 2020 06:47:35 +0000
Message-ID: <95104.rc470946440@nixpkgs.nixlore.dev>
In-Reply-To: <95104.rc469818275@nixpkgs.nixlore.dev>
References: <95104@nixpkgs.nixlore.dev> <95104.rc469818275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95104#discussion_r470946440
X-GitHub-Login: kcalvinalvin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/btcpayserver/default.nix b/pkgs/applications/blockchains/btcpayserver/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +      cp -r ./* $out
> +      ln -s $out/bin/run.sh $out/bin/btcpayserver
> +  '';
> +
> +  dontStrip = true;
> +
> +  meta = with lib; {
> +    description = "BTCPay Server is a self-hosted, open-source cryptocurrency payment processor. It's secure, private, censorship-resistant and free";

Will push a fix
