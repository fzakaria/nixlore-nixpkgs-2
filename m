From: "apeyroux" <apeyroux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] msglint: init at 1.04
Date: Wed, 27 Jan 2021 19:51:02 +0000
Message-ID: <99319.rc565590231@nixpkgs.nixlore.dev>
In-Reply-To: <99319.rc498829242@nixpkgs.nixlore.dev>
References: <99319@nixpkgs.nixlore.dev> <99319.rc498829242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99319#discussion_r565590231
X-GitHub-Login: apeyroux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/msglint/default.nix b/pkgs/applications/misc/msglint/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    sha256 = "1yasj6nijip3z86m526bsssd5vgqrx233azvpz1c0z564wngvzbm";
> +  };
> +
> +  patches = [ ./fixfree.patch ];
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp msglint $out/bin/msglint

should or can ? :)
