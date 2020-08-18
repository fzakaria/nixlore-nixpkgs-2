From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cloud-init: 0.7.9 -> 20.2 (python3!)
Date: Tue, 18 Aug 2020 14:15:36 +0000
Message-ID: <95746.rc472230585@nixpkgs.nixlore.dev>
In-Reply-To: <95746.rc472159573@nixpkgs.nixlore.dev>
References: <95746@nixpkgs.nixlore.dev> <95746.rc472159573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95746#discussion_r472230585
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/cloud-init/0001-add-nixos-support.patch b/pkgs/tools/virtualization/cloud-init/0001-add-nixos-support.patch
> @@ -72,7 +95,7 @@ diff -ruN cloud-init-0.7.6.orig/cloudinit/distros/nixos.py cloud-init-0.7.6/clou
>  +        if not conf:
>  +            conf = HostnameConf('')
>  +        conf.set_hostname(your_hostname)
> -+        util.write_file(out_fn, str(conf), 0644)

It will use the permission of the old file, which is `.r--r--r-- 14 root  1 Jan  1970  /nix/store/g1mkk8lygngbzvm632wbmnm8xxf9dymz-etc-hostname
`
