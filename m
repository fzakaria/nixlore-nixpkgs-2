From: "belevy" <belevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using Docker on AWS EC2 breaks EC2 metadata route because of DHCP
Date: Mon, 20 May 2024 18:29:58 +0000
Message-ID: <109389.c2120983358@nixpkgs.nixlore.dev>
In-Reply-To: <109389@nixpkgs.nixlore.dev>
References: <109389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109389#issuecomment-2120983358
X-GitHub-Login: belevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just ran into this issue and wasted a fair bit of time. While `networking.useNetworkd` does work as suggested this seems like a really confusing problem and is far more wide reaching than just EC2 metadata. I believe GCE also uses the same metadata endpoint and there are a whole host of other services that expose 169.254 ips.
