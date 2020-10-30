From: "luc65r" <luc65r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Add step-ca 0.15.5
Date: Fri, 30 Oct 2020 15:03:44 +0000
Message-ID: <102131.rc515164656@nixpkgs.nixlore.dev>
In-Reply-To: <102131.patch.9e88b956bfbd@nixpkgs.nixlore.dev>
References: <102131@nixpkgs.nixlore.dev> <102131.patch.9e88b956bfbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102131#discussion_r515164656
X-GitHub-Login: luc65r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/step-ca/0.15.nix b/pkgs/tools/security/step-ca/0.15.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp -v bin/* $out/bin
> +  '';
> +
> +  meta = with lib; {
> +    description = "A private certificate authority (X.509 & SSH) & ACME server for secure automated certificate management, so you can use TLS everywhere & SSO for SSH";

This `description` may be tool long, you can put it in `longDescription` and write a smaller one.
