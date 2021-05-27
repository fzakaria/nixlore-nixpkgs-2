From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/podman: Add docker socket support
Date: Thu, 27 May 2021 00:21:08 +0000
Message-ID: <123841.rc640203257@nixpkgs.nixlore.dev>
In-Reply-To: <123841.patch.b6570e723836@nixpkgs.nixlore.dev>
References: <123841@nixpkgs.nixlore.dev> <123841.patch.b6570e723836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123841#discussion_r640203257
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/podman-tls-ghostunnel.nix b/nixos/tests/podman-tls-ghostunnel.nix
> @@ -0,0 +1,150 @@
> [...]
> +
> +        };
> +
> +      client = { ... }: {
> +        environment.systemPackages = [
> +          # Installs the docker _client_ only
> +          # Normally, you'd want `virtualisation.docker.enable = true;`.
> +          pkgs.docker

Opened https://github.com/NixOS/nixpkgs/pull/124561 so we can use a client only package.
