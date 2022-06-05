From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: update git.kernel.org/cgit homepage URLs
Date: Sun, 05 Jun 2022 15:55:37 +0000
Message-ID: <176405.rc889707219@nixpkgs.nixlore.dev>
In-Reply-To: <176405.patch.690125bd0aa0@nixpkgs.nixlore.dev>
References: <176405@nixpkgs.nixlore.dev> <176405.patch.690125bd0aa0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176405#discussion_r889707219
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

is patching patches necessary here? the links do still work after all (except for a few that redirect to the new urls but end up broken because they don't include revision info and the file moved since then)
