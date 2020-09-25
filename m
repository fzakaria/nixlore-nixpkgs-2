From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: enable homed
Date: Fri, 25 Sep 2020 21:22:58 +0000
Message-ID: <98299.rc495240873@nixpkgs.nixlore.dev>
In-Reply-To: <98299.rc495203957@nixpkgs.nixlore.dev>
References: <98299@nixpkgs.nixlore.dev> <98299.rc495203957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98299#discussion_r495240873
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -1,22 +1,57 @@
> [...]
> +# Mandatory dependencies
> +, libcap
> +, utillinux
> +, kbd
> +, kmod
> +
> +# Optional dependencies
> +, pam, cryptsetup, lvm2, audit, acl

And wouldn't that be a reason to keep `systemdMinimal`?
