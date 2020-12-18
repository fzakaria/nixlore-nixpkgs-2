From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linux_lqx: init at 5.9.15
Date: Fri, 18 Dec 2020 12:08:45 +0000
Message-ID: <107148.rc545791043@nixpkgs.nixlore.dev>
In-Reply-To: <107148.patch.0fdf69260a0d@nixpkgs.nixlore.dev>
References: <107148@nixpkgs.nixlore.dev> <107148.patch.0fdf69260a0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107148#discussion_r545791043
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/linux-lqx.nix b/pkgs/os-specific/linux/kernel/linux-lqx.nix
> @@ -0,0 +1,24 @@
> [...]
> +let
> +  version = "5.9.15";
> +in
> +
> +buildLinux (args // {
> +  modDirVersion = "${version}-lqx1";
> +  inherit version;
> +  isZen = true;

Same source as zen, so I didn't bother adding `isLqx`
