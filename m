From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deterministic-uname: init
Date: Tue, 10 Jan 2023 21:16:14 +0000
Message-ID: <210102.rc1066355829@nixpkgs.nixlore.dev>
In-Reply-To: <210102@nixpkgs.nixlore.dev>
References: <210102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210102#discussion_r1066355829
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fake-uname/fake-uname.sh b/pkgs/build-support/fake-uname/fake-uname.sh
> @@ -0,0 +1,179 @@
> [...]
> +NODENAME_VAL=nixpkgs
> +KERNEL_RELEASE_VAL=@modDirVersion@
> +# #1-NixOS SMP PREEMPT_DYNAMIC Wed Dec 14 10:41:06 UTC 2022
> +KERNEL_VERSION_VAL="#1-NixOS Tue Jan 1 00:00:00 UTC 1980"
> +MACHINE_VAL=@processor@
> +PROCESSOR_VAL=unknown
> +HARDWARE_PLATFORM_VAL=unknown
> +OPERATING_SYSTEM_VAL=GNU/Linux

we should add `uname -o` (`-o, --operating-system   print the operating system`) to
https://github.com/NixOS/nixpkgs/blob/23776053143c7cf4ac6f5c68c1779d278748cbd9/lib/systems/default.nix#L88-L115

@amjoseph-nixpkgs
