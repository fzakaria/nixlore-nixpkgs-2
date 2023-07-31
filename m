From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kdocker: init at 5.4
Date: Mon, 31 Jul 2023 05:56:26 +0000
Message-ID: <246238.rc1278820903@nixpkgs.nixlore.dev>
In-Reply-To: <246238.rc1278813289@nixpkgs.nixlore.dev>
References: <246238@nixpkgs.nixlore.dev> <246238.rc1278813289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246238#discussion_r1278820903
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/kdocker/default.nix b/pkgs/tools/X11/kdocker/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    done
> +    for t in target icons desktop appdata; do
> +      sed -i "s|$t.path = /usr|$t.path = $out|" kdocker.pro
> +    done
> +    sed -i "s|/etc/bash_completion.d|$out/share/bash-completion/completions|" kdocker.pro
> +  '';
> +
> +  meta = with lib; {

Oops my bad. Sorry !

Could you please sort alphabetically the meta attributes?
