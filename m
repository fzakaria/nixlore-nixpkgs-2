From: "Cynerd" <Cynerd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: build dri for arm
Date: Thu, 16 Mar 2023 08:53:06 +0000
Message-ID: <221290.c1471543990@nixpkgs.nixlore.dev>
In-Reply-To: <221290@nixpkgs.nixlore.dev>
References: <221290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221290#issuecomment-1471543990
X-GitHub-Login: Cynerd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> tegra only works with aarch64 SoCs I believe, not 100% sure about panfrost but I can't think of any armv7 SoCs with Bifrost or newer GPUs off the top of my head.

Let's drop them in that case. I just went through tegra boards and checked if there were some arm 32bit, but I haven't checked their GPUs. I went with the safe side expecting that unnecessary ones will be pointed out by someone. So let's drop those.

> Sounds OK (except a bit big for master), though I don't really know much about 32-bit ARMs. Nit: maybe I'd prefer to reduce the copy&paste and keep the common drivers in a common list. (stdenv.isAarch64 || stdenv.isAarch32)

Both suggestions make sense.
