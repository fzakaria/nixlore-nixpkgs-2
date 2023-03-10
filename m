From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Pipewire 0.3.67 + big module cleanup
Date: Fri, 10 Mar 2023 11:56:16 +0000
Message-ID: <220332.rc1132281448@nixpkgs.nixlore.dev>
In-Reply-To: <220332.rc1132110049@nixpkgs.nixlore.dev>
References: <220332@nixpkgs.nixlore.dev> <220332.rc1132110049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220332#discussion_r1132281448
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pipewire/default.nix b/pkgs/development/libraries/pipewire/default.nix
> @@ -216,30 +206,7 @@ let
> [...]
> -          paths-lib = [
> -            "lib/alsa-lib/libasound_module_pcm_pipewire.so"
> -            "share/alsa-card-profile/mixer"
> -          ];
> -        };
> -      };
> -    };
> +    passthru.tests = nixosTests.installed-tests.pipewire;

Ah okay, that is even more convenient then.
