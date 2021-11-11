From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-kernel: enable BPF_LSM
Date: Thu, 11 Nov 2021 07:43:05 +0000
Message-ID: <144227.c966062383@nixpkgs.nixlore.dev>
In-Reply-To: <144227@nixpkgs.nixlore.dev>
References: <144227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144227#issuecomment-966062383
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What's the supporting use case for this? Seems like unlikely that a mainstream user would need to use this.

I can see how this could be used for container security policies - but I have not seen any mainstream container runtimes using it yet (I guess because it's still quite fresh?). Since we don't enable any LSM in NixOS by default this probably does not have any effects for mainstream user (except slightly higher disk space for the kernel module) and then it seems to be only used in lsm when enabled during boot.
