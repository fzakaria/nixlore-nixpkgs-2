From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] alt-server: init at 0.0.5
Date: Sun, 30 Jul 2023 18:36:02 +0000
Message-ID: <246161.rc1278601944@nixpkgs.nixlore.dev>
In-Reply-To: <246161.r1553680779@nixpkgs.nixlore.dev>
References: <246161@nixpkgs.nixlore.dev> <246161.r1553680779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246161#discussion_r1278601944
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/alt-server/default.nix b/pkgs/tools/misc/alt-server/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp $src $out/bin/alt-server
> +    chmod u+rx $out/bin/alt-server
> +  '';
> +
> +  BuildInputs = [

Mind the case.

it's `buildinputs`, not `BuildInputs`.
