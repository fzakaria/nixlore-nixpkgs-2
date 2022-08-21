From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkcrack: init at 1.2.2
Date: Sun, 21 Aug 2022 13:40:55 +0000
Message-ID: <184063.rc950848298@nixpkgs.nixlore.dev>
In-Reply-To: <184063.r1079675117@nixpkgs.nixlore.dev>
References: <184063@nixpkgs.nixlore.dev> <184063.r1079675117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184063#discussion_r950848298
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/pkcrack/default.nix b/pkgs/tools/archivers/pkcrack/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    cp -R ../doc/ $out/share/doc/pkcrack
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://www.unix-ag.uni-kl.de/~conrad/krypto/pkcrack.html";
> +    description = "Breaking PkZip-encryption";

Description should go to the first place in meta
