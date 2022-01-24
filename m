From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Electrum-grs: init at 4.1.5
Date: Mon, 24 Jan 2022 19:54:33 +0000
Message-ID: <156565.rc791103127@nixpkgs.nixlore.dev>
In-Reply-To: <156565.rc791098884@nixpkgs.nixlore.dev>
References: <156565@nixpkgs.nixlore.dev> <156565.rc791098884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156565#discussion_r791103127
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/electrum-grs/default.nix b/pkgs/applications/misc/electrum-grs/default.nix
> @@ -0,0 +1,131 @@
> [...]
> +  '';
> +
> +  postFixup = lib.optionalString enableQt ''
> +    wrapQtApp $out/bin/electrum-grs
> +  '';
> +
> +  postCheck = ''
> +    $out/bin/electrum-grs help >/dev/null

Ah, alright :+1:
