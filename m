From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/rspamd: add sandbox
Date: Sun, 20 Sep 2020 16:34:22 +0000
Message-ID: <93293.c695807300@nixpkgs.nixlore.dev>
In-Reply-To: <93293@nixpkgs.nixlore.dev>
References: <93293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93293#issuecomment-695807300
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Mic92 I have not yet found a way I really like. I think in my current setup the socket is accessible to world, but that is not really an elegant solution.
> 
> If anyone has ideas or a patches I'd be happy to see and integrate those. Or if anyone wants to take over I would be good with that, too. :)

acl might be able to solve this, but this might not work on all filesystems, we support.
