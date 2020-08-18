From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cloud-init: 0.7.9 -> 20.2 (python3!)
Date: Tue, 18 Aug 2020 12:51:44 +0000
Message-ID: <95746.rc472159573@nixpkgs.nixlore.dev>
In-Reply-To: <95746.patch.831067656061@nixpkgs.nixlore.dev>
References: <95746@nixpkgs.nixlore.dev> <95746.patch.831067656061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95746#discussion_r472159573
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/cloud-init/0001-add-nixos-support.patch b/pkgs/tools/virtualization/cloud-init/0001-add-nixos-support.patch
> @@ -72,7 +95,7 @@ diff -ruN cloud-init-0.7.6.orig/cloudinit/distros/nixos.py cloud-init-0.7.6/clou
>  +        if not conf:
>  +            conf = HostnameConf('')
>  +        conf.set_hostname(your_hostname)
> -+        util.write_file(out_fn, str(conf), 0644)

is 0644 the default mode if left unspecified?
