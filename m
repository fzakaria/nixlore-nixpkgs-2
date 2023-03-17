From: "spikespaz" <spikespaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/regreet: init
Date: Fri, 17 Mar 2023 22:47:22 +0000
Message-ID: <221075.rc1140785700@nixpkgs.nixlore.dev>
In-Reply-To: <221075.patch.692c28ec10f0@nixpkgs.nixlore.dev>
References: <221075@nixpkgs.nixlore.dev> <221075.patch.692c28ec10f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221075#discussion_r1140785700
X-GitHub-Login: spikespaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/regreet.nix b/nixos/modules/programs/regreet.nix
> @@ -0,0 +1,75 @@
> [...]
> +        [ReGreet Readme](https://github.com/rharish101/ReGreet#set-as-default-session).
> +
> +        A minimal configuration that launches ReGreet in {command}`cage` is
> +        enabled by this module by default.
> +      '';
> +    };
> +
> +    package = lib.mkPackageOptionMD pkgs [ "greetd" "regreet" ] { };

Just curious, why did you add the `greetd` package here?
