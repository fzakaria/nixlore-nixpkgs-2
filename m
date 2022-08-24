From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Darwin sandbox breaks Go 1.18 vendor download
Date: Wed, 24 Aug 2022 03:56:19 +0000
Message-ID: <182889.c1225158845@nixpkgs.nixlore.dev>
In-Reply-To: <182889@nixpkgs.nixlore.dev>
References: <182889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182889#issuecomment-1225158845
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



>  error 23:15:18.559640-0400 kernel Sandbox: req(42655) deny(1) mach-lookup com.apple.trustd.agent

I know you most likely did add it correctly, but this log message is saying otherwise and I have no clue why that would be the case.

I assume checking the sandbox-network.sb file as before does show the com.apple.trustd.agent line, right?

If so, I'm stumped. I'll get a macOS 11 VM going ASAP and see if I can figure this out.
