From: "miallo" <miallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos:nixos-rebuild: allow switching to a specific generation number
Date: Fri, 05 Feb 2021 12:35:21 +0000
Message-ID: <105910.rc570937598@nixpkgs.nixlore.dev>
In-Reply-To: <105910@nixpkgs.nixlore.dev>
References: <105910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105910#discussion_r570937598
X-GitHub-Login: miallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/administration/rollback.xml b/nixos/doc/manual/administration/rollback.xml
> @@ -30,12 +30,24 @@
> [...]
> +  where <replaceable>N</replaceable> is the number of the NixOS generation you
> +  want to switch to.
> +  To get a list of available generations, you can run
> +  <screen>
> +   <prompt># </prompt>nixos-rebuild list-generations
> +   Generation  NixOS version           Kernel  Build-date
> +   <replaceable>...</replaceable>
> +   99          21.03.20210103.44ac7cb  5.9.9   Sun 2021-01-03 21:00:00

The example format is outdated
