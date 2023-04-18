From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] publii: init at 0.42.0
Date: Tue, 18 Apr 2023 01:35:19 +0000
Message-ID: <226522.rc1169402796@nixpkgs.nixlore.dev>
In-Reply-To: <226522.patch.c55f97b61669@nixpkgs.nixlore.dev>
References: <226522@nixpkgs.nixlore.dev> <226522.patch.c55f97b61669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226522#discussion_r1169402796
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/publii/default.nix b/pkgs/development/web/publii/default.nix
> @@ -0,0 +1,103 @@
> [...]
> +    mkdir -p $out/bin
> +
> +    mv usr/share $out
> +    substituteInPlace $out/share/applications/${pname}.desktop \
> +      --replace 'Exec=/opt/Publii/Publii' 'Exec=${pname}'
> +
> +    mv opt $out
> +    # ln -sf $out/opt/${pname}/${pname} $out/bin/${pname}

is this vestigial?
