From: "klchen0112" <klchen0112@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tidgi: init at 0.9.6
Date: Sat, 18 Nov 2023 14:28:44 +0000
Message-ID: <247713.rc1398217984@nixpkgs.nixlore.dev>
In-Reply-To: <247713.rc1395868845@nixpkgs.nixlore.dev>
References: <247713@nixpkgs.nixlore.dev> <247713.rc1395868845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247713#discussion_r1398217984
X-GitHub-Login: klchen0112
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tidgi/package.nix b/pkgs/by-name/ti/tidgi/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +    mkdir -p $out/Applications
> +    cp -r *.app $out/Applications
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "Customizable personal knowledge-base with git as backup manager and blogging platform.";

I changed description.
