From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jool fails to reload, can't reload
Date: Mon, 28 Aug 2023 17:26:14 +0000
Message-ID: <251954.c1696069970@nixpkgs.nixlore.dev>
In-Reply-To: <251954@nixpkgs.nixlore.dev>
References: <251954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251954#issuecomment-1696069970
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, it should be removed entirely. In general reloading is problematic, becase:
1. on a Jool update you would have to reload the kernel module (to avoid incompatibilities between kernel-userspace)
2. reloading the kernel module interferes with instances not managed by NixOS
