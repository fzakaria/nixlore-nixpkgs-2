From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] os-specific/linux/vmm_clock: add vmm_clock
Date: Mon, 10 Jan 2022 13:39:57 +0000
Message-ID: <153923.c1008883829@nixpkgs.nixlore.dev>
In-Reply-To: <153923@nixpkgs.nixlore.dev>
References: <153923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153923#issuecomment-1008883829
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One thing I am not sure about - I didn't tie this into the top-level, as it should be an optional module (you only need it if you are running under OpenBSD's vmm hypervisor). But because it isn't in top-level, I am not sure how it will be built. Is there some other location I need to add it to?

Yeah, look at `pkgs/top-level/linux-kernels.nix` after L234
