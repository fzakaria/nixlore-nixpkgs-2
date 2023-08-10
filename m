From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qoi: init at unstable-2023-08-10
Date: Thu, 10 Aug 2023 17:33:50 +0000
Message-ID: <245990.rc1290466621@nixpkgs.nixlore.dev>
In-Reply-To: <245990.rc1290457020@nixpkgs.nixlore.dev>
References: <245990@nixpkgs.nixlore.dev> <245990.rc1290457020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245990#discussion_r1290466621
X-GitHub-Login: hzeller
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

Done.
