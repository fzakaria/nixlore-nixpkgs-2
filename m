From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wine64Packages: fix mainProgram
Date: Mon, 27 Jun 2022 02:52:25 +0000
Message-ID: <178832.c1166776971@nixpkgs.nixlore.dev>
In-Reply-To: <178832@nixpkgs.nixlore.dev>
References: <178832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178832#issuecomment-1166776971
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For `wineWow` do we still want the 32-bit `wine` to be default?

I don't use it often (since the instant messenger app LINE stopped working in Wine) and I'm not sure about the use case of most people, but defaulting to `wine64` sounds like a good idea.

BTW, we would need to document it in the release note (as a backward incompatibility) if the we change the mainProgram of a currently working package IMO.

Update: The change is now added.
