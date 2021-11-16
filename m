From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Netfilter packages/updates
Date: Tue, 16 Nov 2021 12:57:33 +0000
Message-ID: <140994.rc750247179@nixpkgs.nixlore.dev>
In-Reply-To: <140994.patch.5fab3c9f720b@nixpkgs.nixlore.dev>
References: <140994@nixpkgs.nixlore.dev> <140994.patch.5fab3c9f720b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140994#discussion_r750247179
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

```suggestion
    description = "Administration tool for arp packet filtering";
    longDescription = ''
      arptables is a user space tool, it is used to set up and maintain the tables of ARP rules in the Linux kernel.
      These rules inspect the ARP frames which they see.
      arptables is analogous to the iptables user space tool,
      but arptables is less complicated.
    '';
    homepage = "https://git.netfilter.org/arptables/";
    downloadPage = "https://netfilter.org/pub/arptables";
    mainProgram = "arptables-legacy";
    license = licenses.gpl2;
    platforms = platforms.linux;
```
