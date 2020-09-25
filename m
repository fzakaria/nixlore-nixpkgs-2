From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: enable homed
Date: Fri, 25 Sep 2020 19:53:28 +0000
Message-ID: <98299.rc495200917@nixpkgs.nixlore.dev>
In-Reply-To: <98299.rc495108855@nixpkgs.nixlore.dev>
References: <98299@nixpkgs.nixlore.dev> <98299.rc495108855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98299#discussion_r495200917
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12212,7 +12212,7 @@ in
>  
>    dbxml = callPackage ../development/libraries/dbxml { };
>  
> -  dbus = callPackage ../development/libraries/dbus { };
> +  dbus = callPackage ../development/libraries/dbus { systemd = systemdMinimal; };

I'd say no. As it's not really related to your PR anymore. It cleans up the diff a bit.
