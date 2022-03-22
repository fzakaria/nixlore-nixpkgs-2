From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] initrd: Opt-in bare bones systemd-based initrd
Date: Tue, 22 Mar 2022 10:50:01 +0000
Message-ID: <164943.rc832031955@nixpkgs.nixlore.dev>
In-Reply-To: <164943.rc831182383@nixpkgs.nixlore.dev>
References: <164943@nixpkgs.nixlore.dev> <164943.rc831182383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164943#discussion_r832031955
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/initrd.nix b/nixos/modules/system/boot/systemd/initrd.nix
> @@ -0,0 +1,366 @@
> [...]
> +      Use systemd in initrd.
> +
> +      Note: This is in very early development and is highly
> +      experimental. Most of the features NixOS supports in initrd are
> +      not yet supported by the intrd generated with this option.
> +    '';
> +
> +    package = mkOption {

Interesting. I'll fetch the code again when you push it and will try it myself
