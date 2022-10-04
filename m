From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytest-xdist: Treat --forked problems on darwin
Date: Tue, 04 Oct 2022 13:28:04 +0000
Message-ID: <194308.c1266999536@nixpkgs.nixlore.dev>
In-Reply-To: <194308@nixpkgs.nixlore.dev>
References: <194308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194308#issuecomment-1266999536
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should give `OBJC_DISABLE_INITIALIZE_FORK_SAFETY=YES` a spin and see where it takes us.
