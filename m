From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cloud-init: 0.7.9 -> 20.2 (python3!)
Date: Tue, 18 Aug 2020 14:18:30 +0000
Message-ID: <95746.rc472232590@nixpkgs.nixlore.dev>
In-Reply-To: <95746.rc472158428@nixpkgs.nixlore.dev>
References: <95746@nixpkgs.nixlore.dev> <95746.rc472158428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95746#discussion_r472232590
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/cloud-init/0001-add-nixos-support.patch b/pkgs/tools/virtualization/cloud-init/0001-add-nixos-support.patch
> @@ -1,18 +1,36 @@
> [...]
> +diff --git a/cloudinit/distros/__init__.py b/cloudinit/distros/__init__.py
> +index c7163e1c..c147e2b3 100755
> +--- a/cloudinit/distros/__init__.py
> ++++ b/cloudinit/distros/__init__.py
> +@@ -46,6 +46,7 @@ OSFAMILIES = {
>       'freebsd': ['freebsd'],
> -     'suse': ['sles'],
> +     'suse': ['opensuse', 'sles'],

Actually github is confusing here. The new version here has `opensuse` here. This is not a change that I made.
