From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clarity-city: init at 1.0.0
Date: Wed, 04 Oct 2023 12:32:58 +0000
Message-ID: <258967.rc1345721966@nixpkgs.nixlore.dev>
In-Reply-To: <258967.r1657398910@nixpkgs.nixlore.dev>
References: <258967@nixpkgs.nixlore.dev> <258967.r1657398910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258967#discussion_r1345721966
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/clarity-city/default.nix b/pkgs/data/fonts/clarity-city/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    install -Dm644 Webfonts/WOFF/*.woff -t $out/share/fonts/woff
> +    install -Dm644 Webfonts/WOFF2/*.woff2 -t $out/share/fonts/woff2
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "Clarity City is an open source sans-serif typeface";

Descriptions [must not](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes) start with the package name
