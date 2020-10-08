From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oberon-risc-emu: init at 2020-08-18
Date: Thu, 08 Oct 2020 21:12:05 +0000
Message-ID: <100042.rc502015215@nixpkgs.nixlore.dev>
In-Reply-To: <100042.patch.bf9162382878@nixpkgs.nixlore.dev>
References: <100042@nixpkgs.nixlore.dev> <100042.patch.bf9162382878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100042#discussion_r502015215
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/oberon-risc-emu/default.nix b/pkgs/misc/emulators/oberon-risc-emu/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +    sha256 = "1iriix3cfcpbkjb5xjb4ysh592xppgprwzp3b6qhwcx44g7kdvxq";
> +  };
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    mv risc $out/bin
> +  '';
> +}

Seems like the `meta` section is missing, which is required.
