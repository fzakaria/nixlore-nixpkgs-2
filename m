From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] apparmor: try again to fix and improve
Date: Thu, 25 Feb 2021 19:32:23 +0000
Message-ID: <101071.c786148416@nixpkgs.nixlore.dev>
In-Reply-To: <101071@nixpkgs.nixlore.dev>
References: <101071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101071#issuecomment-786148416
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Tested in a vm and still works great,
> @Mic92 can you merge this please?

Having `killUnconfinedConfinables` sounds still scary to me. What if it kills your network daemon/vpn while upgrading apparmor rules and you no longer can reach the same machine. I leave this for someone else to merge, since I don't know apparmor in depth.
