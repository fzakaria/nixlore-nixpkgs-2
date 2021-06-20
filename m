From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hash-identifier: init at 1.2
Date: Sun, 20 Jun 2021 17:42:39 +0000
Message-ID: <127490.rc654967113@nixpkgs.nixlore.dev>
In-Reply-To: <127490.rc654851197@nixpkgs.nixlore.dev>
References: <127490@nixpkgs.nixlore.dev> <127490.rc654851197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127490#discussion_r654967113
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/hash-identifier/default.nix b/pkgs/tools/security/hash-identifier/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  dontBuild = true;
> +  doCheck = false;
> +
> +  installPhase = ''
> +    mkdir -p ${placeholder "out"}/bin
> +    cp hash-id.py ${placeholder "out"}/bin/hash-identifier
> +    chmod +x ${placeholder "out"}/bin/hash-identifier
> +  '';

Hm, the patchShebangs doesn't work. Odd. I've never used patchShebangs before so I'm a bit lost.
