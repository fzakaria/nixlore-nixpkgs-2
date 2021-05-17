From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] atop, netatop, nixos/atop: improve packaging and options
Date: Mon, 17 May 2021 11:13:33 +0000
Message-ID: <123053.rc633441526@nixpkgs.nixlore.dev>
In-Reply-To: <123053.rc633151414@nixpkgs.nixlore.dev>
References: <123053@nixpkgs.nixlore.dev> <123053.rc633151414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123053#discussion_r633441526
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/netatop/netatop.service.patch b/pkgs/os-specific/linux/netatop/netatop.service.patch
> @@ -0,0 +1,7 @@
> +--- a/netatop.service
> ++++ b/netatop.service
> +@@ -11,3 +11,3 @@
> + ExecStopPost=@kmod@/bin/rmmod netatop
> +-PIDFile=/var/run/netatop.pid
> ++PIDFile=/run/netatop.pid

@pschyska thanks for letting me know that. Debian switched back in 2013 so I figured pretty much every distro must have switched over by now without ever having verified how valid this assumption was. I am curious which distros have not. Do you have any links I can read up on?

Back on topic... I'm not sure what to say here. I guess the patching is fine then. What do you think @SuperSandro2000?
