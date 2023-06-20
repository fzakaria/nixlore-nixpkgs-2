From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Minecraft client no longer works on NixOS
Date: Tue, 20 Jun 2023 13:55:18 +0000
Message-ID: <179323.c1598840955@nixpkgs.nixlore.dev>
In-Reply-To: <179323@nixpkgs.nixlore.dev>
References: <179323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179323#issuecomment-1598840955
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the detailed walk-through, @rowan-sl.

> Also, if the current `minecraft-launcher` package is this broken, it seems like a good idea to add some sort of warning to it so that people know not to use it?

Can you test if this package works on other platforms? If it does, then it's probably just broken on Linux; Depending on this, either `badPlatforms` or `broken` attribute can be set.
