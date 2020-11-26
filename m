From: "bb2020" <bb2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: add override qemu_full
Date: Thu, 26 Nov 2020 13:19:58 +0000
Message-ID: <94370.rc531024029@nixpkgs.nixlore.dev>
In-Reply-To: <94370.rc531002549@nixpkgs.nixlore.dev>
References: <94370@nixpkgs.nixlore.dev> <94370.rc531002549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94370#discussion_r531024029
X-GitHub-Login: bb2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18870,6 +18870,7 @@ in
>    prototool = callPackage ../development/tools/prototool { };
>  
>    qemu_kvm = lowPrio (qemu.override { hostCpuOnly = true; });
> +  qemu_full = lowPrio (qemu.override { smbdSupport = true; cephSupport = true; });

Isn't this how it is supposed to be? I've seen similar packages like `wine`.
