From: "locnide" <locnide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linuxKernel.packages.linux_xanmod_latest.ddcci-driver
Date: Mon, 07 Aug 2023 21:43:23 +0000
Message-ID: <245395.c1668613349@nixpkgs.nixlore.dev>
In-Reply-To: <245395@nixpkgs.nixlore.dev>
References: <245395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245395#issuecomment-1668613349
X-GitHub-Login: locnide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you @Mikilio  !

> I know you asked for a overlays but I wonder if that's really necessary for one time use.

I wanted to write an overlay to avoid modifying my main config and adding it in my `patch` directory. But your solution will do it for now so I can use ddcci again 🎉

> EDIT: for debugging I'd recommend reading what nixpkgs.overlay actually does and what the default value for nixpkgs.pkgs is

Thanks for the suggestion
