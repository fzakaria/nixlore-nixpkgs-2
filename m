From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/lxc-container: split logic into a profile and installation image module
Date: Mon, 14 Mar 2022 16:45:07 +0000
Message-ID: <164129.rc826165683@nixpkgs.nixlore.dev>
In-Reply-To: <164129.rc826147937@nixpkgs.nixlore.dev>
References: <164129@nixpkgs.nixlore.dev> <164129.rc826147937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164129#discussion_r826165683
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/profiles/lxc-container.nix b/nixos/modules/profiles/lxc-container.nix
> @@ -0,0 +1,58 @@
> [...]
> +        target = "/sbin/init";
> +      }
> +    ];
> +
> +    extraCommands = "mkdir -p proc sys dev";
> +  };
> +
> +  boot.postBootCommands =

Oh right, will move that!
