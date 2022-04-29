From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdepend: init at 2.10.3
Date: Fri, 29 Apr 2022 16:45:55 +0000
Message-ID: <170614.rc861976512@nixpkgs.nixlore.dev>
In-Reply-To: <170614@nixpkgs.nixlore.dev>
References: <170614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170614#discussion_r861976512
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/pdepend/default.nix b/pkgs/development/tools/analysis/pdepend/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    makeWrapper ${php}/bin/php $out/bin/pdepend \
> +      --add-flags "$out/libexec/pdepend/pdepend.phar"
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "
> +      PHP Depend is an adaptation of the established Java

This is a bit long for description, https://nixos.org/manual/nixpkgs/stable/#var-meta-description
