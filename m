From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Netfilter packages/updates
Date: Tue, 16 Nov 2021 12:57:10 +0000
Message-ID: <140994.rc750246781@nixpkgs.nixlore.dev>
In-Reply-To: <140994.rc730122012@nixpkgs.nixlore.dev>
References: <140994@nixpkgs.nixlore.dev> <140994.rc730122012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140994#discussion_r750246781
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/arptables/default.nix b/pkgs/os-specific/linux/arptables/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    license = licenses.gpl2;
> +    platforms = platforms.linux;
> +    longDescription = ''
> +      arptables is a user space tool, it is used to set up and maintain the tables of ARP rules in the Linux kernel.
> +      These rules inspect the ARP frames which they see.
> +      arptables is analogous to the iptables user space tool,
> +      but arptables is less complicated.
> +    '';

> I think it's preferred to only initialize packages if they have a maintainer.

That is a hard requirement according to the contribution guide.
