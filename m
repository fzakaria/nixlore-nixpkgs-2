From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: update git.kernel.org/cgit homepage URLs
Date: Mon, 06 Jun 2022 20:57:53 +0000
Message-ID: <176405.rc890564130@nixpkgs.nixlore.dev>
In-Reply-To: <176405.rc889707219@nixpkgs.nixlore.dev>
References: <176405@nixpkgs.nixlore.dev> <176405.rc889707219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176405#discussion_r890564130
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/cpu-cgroup-v2-patches/4.9.patch b/pkgs/os-specific/linux/kernel/cpu-cgroup-v2-patches/4.9.patch
> @@ -428,7 +428,7 @@ index 000000000000..1ed7032d4472
>  +solution, and details the disagreements and arguments.  The latest
>  +version of this document can be found at the following URL.
>  +
> -+ https://git.kernel.org/cgit/linux/kernel/git/tj/cgroup.git/tree/Documentation/cgroup-v2-cpu.txt?h=cgroup-v2-cpu

on one hand, yes. on the other this is a part of the patch content and could affect other patches added down the line. (this is admittedly extremely unlikely, not least because 4.9 will be dead in six months. not going to hold on to the point of not changing these.)
