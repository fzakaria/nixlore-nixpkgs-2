From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.hid-nintendo: init at 3.1
Date: Tue, 23 Feb 2021 19:58:46 +0000
Message-ID: <108348.rc581347238@nixpkgs.nixlore.dev>
In-Reply-To: <108348.patch.1c1e51ce318c@nixpkgs.nixlore.dev>
References: <108348@nixpkgs.nixlore.dev> <108348.patch.1c1e51ce318c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108348#discussion_r581347238
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/hid-nintendo/default.nix b/pkgs/os-specific/linux/hid-nintendo/default.nix
> @@ -0,0 +1,42 @@
> +# References:

May as well remove the references, they are generic Linux kernel module packing information rather than anything hid-nintendo specific.
