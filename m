From: "Wulfsta" <Wulfsta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neworking.defaultGateway6 is not stateful across reboots
Date: Sat, 25 Sep 2021 03:06:57 +0000
Message-ID: <138838.c927001025@nixpkgs.nixlore.dev>
In-Reply-To: <138838@nixpkgs.nixlore.dev>
References: <138838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138838#issuecomment-927001025
X-GitHub-Login: Wulfsta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree, it should set it on boot, but something is happening such that it is not. Looking at the status after boot, it appears the script has been run without detected failures (the script has sensible commands in it as well), but the entry is not in the table. Restarting the service as you suggested does properly add the entry to the routing table. I wonder if the targets are somehow wrong, and another networking component is removing the entry?
