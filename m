From: "SCOTT-HAMILTON" <SCOTT-HAMILTON@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nikto: init at 2.2.0
Date: Sun, 31 Jan 2021 12:14:24 +0000
Message-ID: <111299.rc567417019@nixpkgs.nixlore.dev>
In-Reply-To: <111299.rc567265791@nixpkgs.nixlore.dev>
References: <111299@nixpkgs.nixlore.dev> <111299.rc567265791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111299#discussion_r567417019
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/nikto/default.nix b/pkgs/tools/networking/nikto/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir $out
> +    install -d "$out/share"
> +    cp -a program/* "$out/share"
> +    install -Dm 755 "program/nikto.pl" "$out/bin/nikto"
> +    install -Dm 644 program/nikto.conf.default "$out/etc/nikto.conf"
> +    install -Dm 644 documentation/nikto.1 "$out/share/man/man1/nikto.1"

Fixed, thanks !
