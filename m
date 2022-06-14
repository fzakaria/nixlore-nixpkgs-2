From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pkg-config: fixes for prefixed pkg-config
Date: Tue, 14 Jun 2022 22:51:30 +0000
Message-ID: <176952.c1155784501@nixpkgs.nixlore.dev>
In-Reply-To: <176952@nixpkgs.nixlore.dev>
References: <176952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176952#issuecomment-1155784501
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But, I think this needs some consideration indeed, and there's definitely packages out there that don't do the right thing with pkg-config. So some fixes here and there are inevitable if we push this through.

There will be a bigger amount of packages which just use ``pkg-config`` in some form or another and fixing those won't be a good usage of our time. Sure this would aid cross compiling but the price we pay for it is to high IMO.
