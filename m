From: "dsx" <dsx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Add step-ca 0.15.5
Date: Fri, 30 Oct 2020 16:41:01 +0000
Message-ID: <102131.rc515230387@nixpkgs.nixlore.dev>
In-Reply-To: <102131.rc515164656@nixpkgs.nixlore.dev>
References: <102131@nixpkgs.nixlore.dev> <102131.rc515164656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102131#discussion_r515230387
X-GitHub-Login: dsx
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

I copied this from default.nix. Do you want me to fix both files?
