From: "inkpot-monkey" <inkpot-monkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Netfilter packages/updates
Date: Sat, 16 Oct 2021 17:25:28 +0000
Message-ID: <140994.rc730290172@nixpkgs.nixlore.dev>
In-Reply-To: <140994.rc730122012@nixpkgs.nixlore.dev>
References: <140994@nixpkgs.nixlore.dev> <140994.rc730122012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140994#discussion_r730290172
X-GitHub-Login: inkpot-monkey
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

I wasnt sure what the consensus is on this (previously packages have been added that have been EOF'd) and this packages is present in other OS's https://repology.org/project/arptables/versions  so thought it might be worth adding in case future users might require it.

Happy to drop it if not needed
