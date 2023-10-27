From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lanzaboote-stub: init at 0.3.0
Date: Fri, 27 Oct 2023 05:29:50 +0000
Message-ID: <231951.rc1374088524@nixpkgs.nixlore.dev>
In-Reply-To: <231951.rc1371765044@nixpkgs.nixlore.dev>
References: <231951@nixpkgs.nixlore.dev> <231951.rc1371765044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231951#discussion_r1374088524
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
> @@ -297,6 +297,19 @@ rec {
>      platform = {};
>    };
>  
> +  #
> +  # UEFI
> +  #
> +
> +  # FIXME: this system double data may be disputed.

> > running Nix on UEFI
> 
> I'm still waiting for somebody to explain what advantages this has over using directbooted Linux `kexec()` as a bootloader (i.e. `petitboot`).
> 
> The pre-`kexec()` Linux kernel can already do all these things, and can run tvix -- today, with no further modifications.  I netboot my build cluster machines this way, it's great.  No PXE garbage, zeroconf instead of dhcp, etc etc. 

I think you're right that it's better to run Linux.
Nevertheless, this does not preclude making good use of UEFI systems.
