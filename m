From: "sbourdeauducq" <sbourdeauducq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi device tree overlays do not apply on 21.05
Date: Thu, 10 Jun 2021 08:09:04 +0000
Message-ID: <125354.c858409619@nixpkgs.nixlore.dev>
In-Reply-To: <125354@nixpkgs.nixlore.dev>
References: <125354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125354#issuecomment-858409619
X-GitHub-Login: sbourdeauducq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I never needed anything from it for correct Pi support.

Without this package, things like the PoE fan cannot work AFAICT.

> It's also trivial to grab a DTS file, adjust compatible string and use the NixOS mechanism.

It would appear that it is not trivial (or maybe I'm an idiot) since this only worked on RPI 4 when I tried it.

The older code is simpler and works with RPI 3 and 4. What was the motivation for the change?
