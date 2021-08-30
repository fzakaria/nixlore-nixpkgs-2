From: "sefidel" <sefidel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oni2: init at 0.5.7
Date: Mon, 30 Aug 2021 12:40:34 +0000
Message-ID: <136101.rc698452886@nixpkgs.nixlore.dev>
In-Reply-To: <136101.rc698355975@nixpkgs.nixlore.dev>
References: <136101@nixpkgs.nixlore.dev> <136101.rc698355975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136101#discussion_r698452886
X-GitHub-Login: sefidel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/oni2/default.nix b/pkgs/applications/editors/oni2/default.nix
> @@ -0,0 +1,273 @@
> [...]
> +    url =
> +      "https://github.com/onivim/oni2/blob/master/Outrun-Labs-EULA-v1.1.md";
> +    free = false;
> +  };
> +  version = "0.5.7";
> +  rev = "v0.5.7";
> +  sha256 = "NlN0Ntdwtx5XLjd1ltUzv/bjmJQR5eyRqtmicppP6YU=";
> +  fetchDepsSha256 = "k7G6jPJfxCCSuSucPfiXljCVJhmjl/BxWMCEjv2tfhA=";

Sure.
NixOS 21.11.20210828.9bd51f0 (Porcupine) x86_64

didn't got that error when I ran `nix-build -A oni2`, so I guess It's something with `nixpkgs-review`.
tried corrupting the hash & ran nix build with --refresh, got the current hash. I guess this is resolved now.

By the way, are you sure that you have checked the execution of the binaries? ran `./result/bin/Oni2` and nothing happened. no errors, program just closes instantly.
