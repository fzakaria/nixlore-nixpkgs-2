From: "SohamG" <SohamG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adcli: init at 0.9.1
Date: Thu, 14 Jul 2022 00:12:51 +0000
Message-ID: <181261.rc920606517@nixpkgs.nixlore.dev>
In-Reply-To: <181261.rc920412480@nixpkgs.nixlore.dev>
References: <181261@nixpkgs.nixlore.dev> <181261.rc920412480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181261#discussion_r920606517
X-GitHub-Login: SohamG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/adcli/default.nix b/pkgs/os-specific/linux/adcli/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  buildInputs = [ openldap libkrb5 libxslt cyrus_sasl util-linux ];
> +
> +  configureFlags = [ "--disable-doc" "--disable-debug" ];
> +
> +  meta = with lib; {
> +    homepage = "https://www.freedesktop.org/software/realmd/adcli/adcli.html";
> +    description =
> +      "A helper library and tools for Active Directory client operations.";

Should be fixed.
