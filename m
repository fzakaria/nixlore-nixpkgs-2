From: "znewman01" <znewman01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild should treat any build/target host as an SSH target
Date: Thu, 12 May 2022 01:01:41 +0000
Message-ID: <148918.c1124422265@nixpkgs.nixlore.dev>
In-Reply-To: <148918@nixpkgs.nixlore.dev>
References: <148918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148918#issuecomment-1124422265
X-GitHub-Login: znewman01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> On the flip side, it is at least conceivable that someone has mapped "localhost" to some other IP.

I ran into this where I had port-forwarding from a VM configured, so `localhost:2221` forwarded to port 22 on the VM. Using `user@localhost` seems to work around for now.
