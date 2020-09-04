From: "khumba" <khumba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxPackages.system76, system76-acpi, system76-io: init at 1.0.x
Date: Fri, 04 Sep 2020 01:49:14 +0000
Message-ID: <96514.rc483341084@nixpkgs.nixlore.dev>
In-Reply-To: <96514.rc479289677@nixpkgs.nixlore.dev>
References: <96514@nixpkgs.nixlore.dev> <96514.rc479289677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96514#discussion_r483341084
X-GitHub-Login: khumba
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

Nope.  Removed.
