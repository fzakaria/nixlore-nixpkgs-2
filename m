From: "reinux" <reinux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: port forwarding not working, trying to forward to a libvirtd VM
Date: Fri, 07 Feb 2025 22:20:21 +0000
Message-ID: <248346.c2644233371@nixpkgs.nixlore.dev>
In-Reply-To: <248346@nixpkgs.nixlore.dev>
References: <248346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248346#issuecomment-2644233371
X-GitHub-Login: reinux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm currently trying to figure this out as well. For starters, I think internalInterface should be the physical interface and externalInterface should be the virtual interface. That at least gets nmap to report the port as being open.
