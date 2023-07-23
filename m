From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lanzaboote-stub: init at 0.3.0
Date: Sun, 23 Jul 2023 17:05:29 +0000
Message-ID: <231951.rc1271481591@nixpkgs.nixlore.dev>
In-Reply-To: <231951.rc1232422656@nixpkgs.nixlore.dev>
References: <231951@nixpkgs.nixlore.dev> <231951.rc1232422656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231951#discussion_r1271481591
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

@amjoseph-nixpkgs given your last reaction, I am now confused if you are against or in favor of this :D. Or if you disagree that Cargo lockfiles slowing down Git is a Git problem and individual crate building slowing down Nix remote builder protocol is a Nix problem?
