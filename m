From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Package gprbuild, xmlada, gnatcoll-* and properly build ada-mode
Date: Mon, 26 Jul 2021 15:08:54 +0000
Message-ID: <131076.rc676695059@nixpkgs.nixlore.dev>
In-Reply-To: <131076@nixpkgs.nixlore.dev>
References: <131076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131076#discussion_r676695059
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gnatcoll/db.nix b/pkgs/development/libraries/gnatcoll/db.nix
> @@ -0,0 +1,117 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +    make -C ${component} $makeFlags install
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    homepage = "https://github.com/AdaCore/gnatcoll-db";

meta is incomplete.
