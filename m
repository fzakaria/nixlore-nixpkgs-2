From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sddm: enable Wayland support
Date: Tue, 03 Oct 2023 11:22:44 +0000
Message-ID: <242009.c1744760738@nixpkgs.nixlore.dev>
In-Reply-To: <242009@nixpkgs.nixlore.dev>
References: <242009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242009#issuecomment-1744760738
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How is that happened? I patch nixpkgs with the changes I proposed for this and sddm wayland works just fine with kwin.

That was me testing it without the patches. With the patches, it should work.

> Is this a typo? KWin is advanced while Weston is basic.

No, it's not in fact a typo. KWin relies on KScreen for display power management, which does not run in the SDDM "session". Weston has it integrated.

> For proper functionality. I bet there will be a lot of problems with Weston.

No but like, specifically? What functionality is required to run a greeter that Weston is missing?
