From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/podman: Add docker socket support
Date: Mon, 24 May 2021 07:20:06 +0000
Message-ID: <123841.rc637740887@nixpkgs.nixlore.dev>
In-Reply-To: <123841@nixpkgs.nixlore.dev>
References: <123841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123841#discussion_r637740887
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/podman-compat.nix b/nixos/tests/podman-compat.nix
> @@ -0,0 +1,83 @@
> [...]
> +            isNormalUser = true;
> +            home = "/home/mallory";
> +            description = "Mallory Foobar";
> +          };
> +
> +        };
> +
> +      client = { ... }: {

The `client` node isn't used in this test.
