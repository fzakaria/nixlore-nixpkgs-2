From: "anderslundstedt" <anderslundstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spotifyd: 0.3.4 -> 0.3.5
Date: Fri, 12 May 2023 14:54:33 +0000
Message-ID: <227382.r1424675614@nixpkgs.nixlore.dev>
In-Reply-To: <227382@nixpkgs.nixlore.dev>
References: <227382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227382#pullrequestreview-1424675614
X-GitHub-Login: anderslundstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently have no NixOS machine with sound, neither a Linux one with nixpkgs installed. Builds on Mac OS, but I get the following error:

```
error sending packet Os { code: 65, kind: HostUnreachable, message: "No route to host" }
```

I get the same error with 0.3.4 (from unstable) and with 0.3.3 (from stable) so I guess this is due to some config problem for me. Perhaps relevant:

https://github.com/Spotifyd/spotifyd/issues/1026

The official builds all crashes for me so I cannot compare with them.

Sorry, that I cannot provide a more informed review.
