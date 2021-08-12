From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ssh: cleanup UseDNS setting
Date: Thu, 12 Aug 2021 11:39:23 +0000
Message-ID: <133607.c897567201@nixpkgs.nixlore.dev>
In-Reply-To: <133607@nixpkgs.nixlore.dev>
References: <133607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133607#issuecomment-897567201
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

there's so many `x: if x then "yes" else "no"` in nixpkgs we've seen so far, maybe now would be a good time to add a lib function for that?
