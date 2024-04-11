From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] maestral: enable darwin support
Date: Thu, 11 Apr 2024 13:31:04 +0000
Message-ID: <235871.c2049701647@nixpkgs.nixlore.dev>
In-Reply-To: <235871@nixpkgs.nixlore.dev>
References: <235871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235871#issuecomment-2049701647
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your review!
This patch in watchdog causes the maestral test to fail.  But I don't know what it does.
I'll try to see if it works on the real machine.
https://github.com/NixOS/nixpkgs/blob/4cba8b53da471aea2ab2b0c1f30a81e7c451f4b6/pkgs/development/python-modules/watchdog/force-kqueue.patch#L9-L13
