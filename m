From: "pimeys" <pimeys@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] prisma-engines: 4.11.0 -> 4.12.0
Date: Thu, 30 Mar 2023 07:39:37 +0000
Message-ID: <223700.c1489838959@nixpkgs.nixlore.dev>
In-Reply-To: <223700@nixpkgs.nixlore.dev>
References: <223700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223700#issuecomment-1489838959
X-GitHub-Login: pimeys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, @ivan! Thanks for this, we need more maintainers.

One thing missing is that by just updating `prisma-engines`, you are breaking `nodePackages.prisma`. You can try out building it, which will give you an error of a wrong sha sum.

Just update the new sum, rebuild and create two commits: one updating `prisma-engines` and another `nodePackages.prisma`.
