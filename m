From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/systems: strip kernel to avoid reference cycles
Date: Mon, 15 May 2023 08:19:52 +0000
Message-ID: <228018.rc1193495948@nixpkgs.nixlore.dev>
In-Reply-To: <228018.rc1181024421@nixpkgs.nixlore.dev>
References: <228018@nixpkgs.nixlore.dev> <228018.rc1181024421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228018#discussion_r1193495948
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/platforms.nix b/lib/systems/platforms.nix
> @@ -28,7 +28,10 @@ rec {
>  
>        baseConfig = "powernv_defconfig";
>        target = "vmlinux";

> Isn't this the thing to change?

Implemented in 9298d32eab6bf636a2aa594a725effc8c0195faa

Testing now.
