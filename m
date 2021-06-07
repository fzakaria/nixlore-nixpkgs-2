From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc: convert boot problems section to CommonMark
Date: Mon, 07 Jun 2021 01:19:13 +0000
Message-ID: <125608.rc646218695@nixpkgs.nixlore.dev>
In-Reply-To: <125608.patch.77cfa5fd07fb@nixpkgs.nixlore.dev>
References: <125608@nixpkgs.nixlore.dev> <125608.patch.77cfa5fd07fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125608#discussion_r646218695
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/administration/boot-problems.section.md b/nixos/doc/manual/administration/boot-problems.section.md
> @@ -0,0 +1,37 @@
> [...]
> +
> +`boot.debug1devices`
> +
> +: Like `boot.debug1`, but runs stage1 until kernel modules are loaded and device nodes are created. This may help with e.g. making the keyboard work.
> +
> +`boot.debug1mounts`
> +
> +: Like `boot.debug1` or `boot.debug1devices`, but runs stage1 until all filesystems that are mounted during initrd are mounted (see [neededForBoot](options.html#opt-fileSystems._name_.neededForBoot)). As a motivating example, this could be useful if you've forgotten to set [neededForBoot](options.html#opt-fileSystems._name_.neededForBoot) on a file system.

You should just use `#opt-fileSystems._name_.neededForBoot`, see https://github.com/NixOS/nixpkgs/issues/102246#issuecomment-854457067
