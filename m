From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systeroid: init at 0.1.1
Date: Sat, 21 May 2022 04:26:52 +0000
Message-ID: <173806.rc878642181@nixpkgs.nixlore.dev>
In-Reply-To: <173806.patch.e9be5fe419c9@nixpkgs.nixlore.dev>
References: <173806@nixpkgs.nixlore.dev> <173806.patch.e9be5fe419c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173806#discussion_r878642181
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/htmldocs.nix b/pkgs/os-specific/linux/kernel/htmldocs.nix
> @@ -0,0 +1,81 @@
> [...]
> +    mkdir -p $out/share/doc
> +    mv Documentation/output $out/share/doc/linux-doc
> +    cp -r Documentation/* $out/share/doc/linux-doc/
> +  '';
> +
> +  meta = with lib; {
> +    description = "Linux kernel html documentation";
> +    platforms = platforms.linux;

`homepage`, `license`, and `maintainers` missing
