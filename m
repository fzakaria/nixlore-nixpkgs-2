From: "t-spr" <t-spr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libcs50: init at 11.0.2
Date: Thu, 01 Jun 2023 15:47:18 +0000
Message-ID: <234804.rc1213357661@nixpkgs.nixlore.dev>
In-Reply-To: <234804.rc1213138449@nixpkgs.nixlore.dev>
References: <234804@nixpkgs.nixlore.dev> <234804.rc1213138449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234804#discussion_r1213357661
X-GitHub-Login: t-spr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libcs50/default.nix b/pkgs/development/libraries/libcs50/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    mkdir $out
> +    cp -R build/lib $out/lib
> +    cp -R build/include $out/include
> +    ln -sf $out/lib/libcs50.so.11.0.2 $out/lib/libcs50.so.11
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/cs50/libcs50";

I don't think the project has a changelog, at least I couldn't find one.
