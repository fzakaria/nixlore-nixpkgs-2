From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adrgen: init at 0.4.0-beta
Date: Fri, 31 Dec 2021 03:18:05 +0000
Message-ID: <152813.rc776915699@nixpkgs.nixlore.dev>
In-Reply-To: <152813.rc776901309@nixpkgs.nixlore.dev>
References: <152813@nixpkgs.nixlore.dev> <152813.rc776901309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152813#discussion_r776915699
X-GitHub-Login: bobby285271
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

And there is [`testVersion`](https://github.com/NixOS/nixpkgs/blob/de49d559382ea05a304589b6fc13c9be68351810/pkgs/build-support/trivial-builders.nix#L724-L755) if you are interested in that. See https://github.com/NixOS/nixpkgs/commit/255c2849248e331d7f0e56a041b80e0014a19177 for how to use it.
