From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lenpaste: init at 1.3
Date: Fri, 02 Jun 2023 18:25:38 +0000
Message-ID: <235623.rc1214683332@nixpkgs.nixlore.dev>
In-Reply-To: <235623.patch.84147995a72c@nixpkgs.nixlore.dev>
References: <235623@nixpkgs.nixlore.dev> <235623.patch.84147995a72c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235623#discussion_r1214683332
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/lenpaste/default.nix b/pkgs/servers/lenpaste/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  fixupPhase = ''
> +    mv $out/bin/lenpaste-unwrapped $out/bin/lenpaste
> +  '';
> +
> +  vendorSha256 = "sha256-PL0dysBn1+1BpZWFW/EUFJtqkabt+XN00YkAz8Yf2LQ=";
> +
> +  meta = with lib; {

Please add `meta.maintainers` with at least one nixpkgs maintainer.
Consider adding yourself.
See https://nixos.org/manual/nixpkgs/unstable/#var-meta-maintainers
