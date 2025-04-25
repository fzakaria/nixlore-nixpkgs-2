From: "gabman15" <gabman15@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: open-hexagon
Date: Fri, 25 Apr 2025 18:47:22 +0000
Message-ID: <223292.c2831172089@nixpkgs.nixlore.dev>
In-Reply-To: <223292@nixpkgs.nixlore.dev>
References: <223292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223292#issuecomment-2831172089
X-GitHub-Login: gabman15
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi I got a working package of the game going. I'm still working on the proper setup for runtime. I had to patch the source code to not run in the same directory as the binary. But it needs certain assets and data available in the running directory. So had to copy them over to a user directory. I think the flow of the logic needs a bit of work but it does seem to run nicely! No music included of course. I think one would need to copy that over from the steam install or wherever on their own.
[open-hexagon](https://github.com/gabman15/nixpkgs/tree/open-hexagon)
