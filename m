From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipewire: do no depend on buildPackages.pipewire
Date: Thu, 28 Jul 2022 09:25:47 +0000
Message-ID: <183193.c1197892943@nixpkgs.nixlore.dev>
In-Reply-To: <183193@nixpkgs.nixlore.dev>
References: <183193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183193#issuecomment-1197892943
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also agree that qemu user mode emulation should only be used for tests and as a last resort. Having a minimal pipewire sounds good to me, maybe we can bug upstream to make it possible to only build the required tool(s).

Also, for normal users `buildPackages.pipewire` should be free in a sense, as it would be in cache (surely it doesn't care about `targetPlatform`?).
