From: "limeytexan" <limeytexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/multipath: add module for multipath-tools package
Date: Thu, 07 Oct 2021 16:36:59 +0000
Message-ID: <139833.rc724351184@nixpkgs.nixlore.dev>
In-Reply-To: <139833.rc721387370@nixpkgs.nixlore.dev>
References: <139833@nixpkgs.nixlore.dev> <139833.rc721387370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139833#discussion_r724351184
X-GitHub-Login: limeytexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/multipath-tools/stage1.patch b/pkgs/os-specific/linux/multipath-tools/stage1.patch
> @@ -0,0 +1,60 @@
> +diff --git a/multipathd/main.c b/multipathd/main.c

I've confirmed in testing that the `sd_notify()` calls when running `multipathd` in stage will silently fail and that multipath works.  :+1:
