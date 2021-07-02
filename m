From: "hagl" <hagl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pscale: Init at 0.51.0
Date: Fri, 02 Jul 2021 19:27:55 +0000
Message-ID: <129005.rc663210509@nixpkgs.nixlore.dev>
In-Reply-To: <129005.patch.2a989bfbcebb@nixpkgs.nixlore.dev>
References: <129005@nixpkgs.nixlore.dev> <129005.patch.2a989bfbcebb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129005#discussion_r663210509
X-GitHub-Login: hagl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -8192,6 +8192,12 @@
> [...]
>      name = "Nicolas B. Pierron";
>    };
> +  pimeys = {
> +    email = "julius@nauk.io";
> +    github = "pimeys";
> +    id = 34967;
> +    name = "Julius de Bruijn";
> +  };

This should go in a separate commit titled “maintainers: add pimeys”: https://nixos.org/manual/nixpkgs/unstable/#var-meta-maintainers
