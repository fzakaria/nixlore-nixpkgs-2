From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caddy: Allow adding external plugins
Date: Thu, 16 May 2024 09:47:28 +0000
Message-ID: <259275.c2114725965@nixpkgs.nixlore.dev>
In-Reply-To: <259275@nixpkgs.nixlore.dev>
References: <259275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259275#issuecomment-2114725965
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even if we might need to apply some more fixes for plugins with C dependencies, it wouldn't change any of the FOD digests of the non-C plugins, right?

So we could land this without solving that particular issue, and worst case we'd need to update FOD digests for plugins with C as we update the packaging expressions regarding that. 

Can this be rebased?
