From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adrgen: init at 0.4.0-beta
Date: Fri, 31 Dec 2021 01:01:33 +0000
Message-ID: <152813.rc776901309@nixpkgs.nixlore.dev>
In-Reply-To: <152813.patch.2d124b5b9aeb@nixpkgs.nixlore.dev>
References: <152813@nixpkgs.nixlore.dev> <152813.patch.2d124b5b9aeb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152813#discussion_r776901309
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/adrgen/default.nix b/pkgs/tools/misc/adrgen/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  vendorSha256 = "sha256-aDtUD+KKKSE0TpSi4+6HXSBMqF/TROZZhT0ox3a8Idk=";
> +
> +  doInstallCheck = true;
> +
> +  installCheckPhase = ''
> +    $out/bin/adrgen version
> +  '';

This should rather be a package test https://nixos.org/manual/nixpkgs/stable/#ssec-inline-package-tests-writing
