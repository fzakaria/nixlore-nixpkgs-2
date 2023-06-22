From: "arbv" <arbv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] box86: init at 0.2.6
Date: Thu, 22 Jun 2023 15:29:38 +0000
Message-ID: <174113.c1602846335@nixpkgs.nixlore.dev>
In-Reply-To: <174113@nixpkgs.nixlore.dev>
References: <174113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174113#issuecomment-1602846335
X-GitHub-Login: arbv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > That is, I think that one needs to add a 32-bit version of nixpkkgs on a 64-bit system and install the package from there.
> 
> That's exactly how it was tested, look closer to the used commands.
> 
> jfyi armv7l is not really supported right now

Aha, I see. Thanks. Then testing it would require a lot of compiling, provided that none of the packages in the binary caches. Verifying it is not straightforward at all.
