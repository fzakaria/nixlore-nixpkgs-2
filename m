From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fanout: init at unstable-2023-07-21
Date: Fri, 21 Jul 2023 01:04:26 +0000
Message-ID: <244599.rc1270135370@nixpkgs.nixlore.dev>
In-Reply-To: <244599@nixpkgs.nixlore.dev>
References: <244599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244599#discussion_r1270135370
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/fanout/remove_udev.patch b/pkgs/os-specific/linux/fanout/remove_udev.patch
> @@ -0,0 +1,14 @@
> [...]
> +@@ -16,6 +16,6 @@ install:
> + 	depmod -a
> + endif
> + 
> +-udev:
> +-	cp udev.d/fanout.rules /etc/udev/rules.d/90-fanout.rules
> +-	udevadm control --reload-rules
> ++# udev:

Is the target is now missing, doesn't this mean it was unuses anyway?
