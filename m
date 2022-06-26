From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] banana-accounting: init at 10.0.12
Date: Sun, 26 Jun 2022 16:56:57 +0000
Message-ID: <179112.rc906845923@nixpkgs.nixlore.dev>
In-Reply-To: <179112.rc906803707@nixpkgs.nixlore.dev>
References: <179112@nixpkgs.nixlore.dev> <179112.rc906803707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179112#discussion_r906845923
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/banana-accounting/default.nix b/pkgs/applications/office/banana-accounting/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  nativeBuildInputs = [
> +    autoPatchelfHook
> +  ];
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp -av . $out
> +    ln -s $out/usr/bin/bananaplus $out/bin/

Can this be moved instead of linked?
