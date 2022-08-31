From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elmPackages.lamdera: init at 1.0.1
Date: Wed, 31 Aug 2022 10:42:00 +0000
Message-ID: <188783.rc959433548@nixpkgs.nixlore.dev>
In-Reply-To: <188783.rc958909652@nixpkgs.nixlore.dev>
References: <188783@nixpkgs.nixlore.dev> <188783.rc958909652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188783#discussion_r959433548
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/elm/packages/lamdera.nix b/pkgs/development/compilers/elm/packages/lamdera.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +
> +  installPhase = ''
> +    install -m755 -D $src $out/bin/lamdera
> +  '';
> +
> +  meta = with lib; {
> +    homepage = https://lamdera.com;

Adding this to ofborg was attempted in https://github.com/NixOS/ofborg/pull/597 but ultimately reverted
