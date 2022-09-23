From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rr: enable on aarch64-linux and disable on older x86s and non-linux
Date: Fri, 23 Sep 2022 19:39:47 +0000
Message-ID: <191808.c1256605068@nixpkgs.nixlore.dev>
In-Reply-To: <191808@nixpkgs.nixlore.dev>
References: <191808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191808#issuecomment-1256605068
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wasn't able to build on aarch64-linux without this chang.

You can build it by ignoring the warning and yes we should expand it to aarch64-linux but I don't see a reason to remove i686 if it works there for us.
