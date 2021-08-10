From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia_x11: fix suspend script paths since 470.57.02
Date: Tue, 10 Aug 2021 14:41:24 +0000
Message-ID: <131838.c896088386@nixpkgs.nixlore.dev>
In-Reply-To: <131838@nixpkgs.nixlore.dev>
References: <131838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131838#issuecomment-896088386
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe this should be backported to 21.05, because that one also offers the problematic version in the beta driver:

https://github.com/NixOS/nixpkgs/blob/b09c989b82f7a4f7319802a1dcf8bfe859d65362/pkgs/os-specific/linux/nvidia-x11/default.nix#L29-L30

See #127693

Do you agree?
