From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxPackages.system76, system76-acpi, system76-io: init at 1.0.x
Date: Fri, 28 Aug 2020 13:28:41 +0000
Message-ID: <96514.rc479289677@nixpkgs.nixlore.dev>
In-Reply-To: <96514@nixpkgs.nixlore.dev>
References: <96514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96514#discussion_r479289677
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/system76-acpi-dkms/default.nix b/pkgs/os-specific/linux/system76-acpi-dkms/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +      owner = "pop-os";
> +      repo = "system76-acpi-dkms";
> +      rev = version;
> +      inherit sha256;
> +    };
> +
> +  hardeningDisable = [ "pic" ];
> +  dontStrip = true;

Question: What does the `dontStrip = true;` do here? Does this use debug symbols in any form? Same for the other kernel modules
