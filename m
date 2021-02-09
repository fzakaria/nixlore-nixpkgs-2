From: "jorsn" <jorsn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openlp: init at 2.4.6
Date: Tue, 09 Feb 2021 19:14:14 +0000
Message-ID: <91291.rc573161336@nixpkgs.nixlore.dev>
In-Reply-To: <91291.rc572465843@nixpkgs.nixlore.dev>
References: <91291@nixpkgs.nixlore.dev> <91291.rc572465843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91291#discussion_r573161336
X-GitHub-Login: jorsn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/openlp/lib.nix b/pkgs/applications/misc/openlp/lib.nix
> @@ -0,0 +1,101 @@
> [...]
> +  '';
> +
> +  preFixup = ''
> +    rm -rf $out/${python.sitePackages}/tests
> +    rm -rf $out/bin
> +  '';
> +
> +  meta = with stdenv.lib; {

Resolved in 660a3abb0850535093bff14b1c8bca56a6ef8cb1.
