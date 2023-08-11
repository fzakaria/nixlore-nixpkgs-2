From: "CobaltCause" <CobaltCause@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam hangs on startup, potentially because of Mesa 23.1.4
Date: Fri, 11 Aug 2023 01:06:55 +0000
Message-ID: <248439.c1674105037@nixpkgs.nixlore.dev>
In-Reply-To: <248439@nixpkgs.nixlore.dev>
References: <248439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248439#issuecomment-1674105037
X-GitHub-Login: CobaltCause
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I used the `hardware.opengl.package{,32}` options to try Mesa 23.1.5, which didn't fix it, but did make the screen not go black. I still get stuck in the same place though. Using that same mechanism to downgrade to Mesa 23.1.3 fixes it too. (Rebooting between every switch for good measure.)
