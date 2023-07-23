From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lanzaboote-stub: init at 0.3.0
Date: Sun, 23 Jul 2023 17:11:51 +0000
Message-ID: <231951.rc1271482324@nixpkgs.nixlore.dev>
In-Reply-To: <231951.rc1232422656@nixpkgs.nixlore.dev>
References: <231951@nixpkgs.nixlore.dev> <231951.rc1232422656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231951#discussion_r1271482324
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/lanzaboote/stub.nix b/pkgs/tools/system/lanzaboote/stub.nix
> @@ -0,0 +1,32 @@
> [...]
> +    hash = "sha256-Fb5TeRTdvUlo/5Yi2d+FC8a6KoRLk2h1VE0/peMhWPs=";
> +  };
> +
> +  sourceRoot = "source/rust/stub";
> +
> +  cargoLock = {
> +    lockFile = ./Cargo-stub.lock;
> +  };

Anyway, I got rid of them. If someone wants them again, they can do a follow up PR and convince everyone.
