From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qoi: init at unstable-2023-08-10
Date: Thu, 10 Aug 2023 17:24:37 +0000
Message-ID: <245990.rc1290457020@nixpkgs.nixlore.dev>
In-Reply-To: <245990.patch.9619d412566f@nixpkgs.nixlore.dev>
References: <245990@nixpkgs.nixlore.dev> <245990.patch.9619d412566f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245990#discussion_r1290457020
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qoi/default.nix b/pkgs/development/libraries/qoi/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    # The actual single-header implementation. Nothing to compile, just install.
> +    mkdir -p ${placeholder "dev"}/include/
> +    install qoi.h ${placeholder "dev"}/include
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {

Please sort the `meta` attributes alphabetically.
