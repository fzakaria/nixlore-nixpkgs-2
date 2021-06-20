From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hash-identifier: init at 1.2
Date: Sun, 20 Jun 2021 23:07:36 +0000
Message-ID: <127490.rc655001198@nixpkgs.nixlore.dev>
In-Reply-To: <127490.rc654999965@nixpkgs.nixlore.dev>
References: <127490@nixpkgs.nixlore.dev> <127490.rc654999965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127490#discussion_r655001198
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/hash-identifier/default.nix b/pkgs/tools/security/hash-identifier/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    sha256 = "2cGF7lRXG+w7QsztbEWanvifPtjOwPNMvm660z4rxZA=";
> +  };
> +
> +  installPhase = ''
> +    patchShebangs --host ./hash-id.py
> +    mv ./hash-id.py ./hash-identifier
> +    mkdir -p $out/bin
> +    install -m775 -t $out/bin hash-identifier

See https://github.com/NixOS/nixpkgs/pull/127490#discussion_r654963819 whole discussion.
