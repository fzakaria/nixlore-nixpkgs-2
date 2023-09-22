From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_6_1,linux_6_5: backport patch from 6.6 for NFS fix
Date: Fri, 22 Sep 2023 07:47:40 +0000
Message-ID: <256526.rc1334014246@nixpkgs.nixlore.dev>
In-Reply-To: <256526.rc1334005845@nixpkgs.nixlore.dev>
References: <256526@nixpkgs.nixlore.dev> <256526.rc1334005845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256526#discussion_r1334014246
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/patches.nix b/pkgs/os-specific/linux/kernel/patches.nix
> @@ -34,6 +34,11 @@
>        patch = ./modinst-arg-list-too-long.patch;
>      };
>  
> +  selinux_empty_opts =
> +    { name = "selinux-empty-opts";
> +      patch = ./selinux-empty-opts.patch;

Done!
