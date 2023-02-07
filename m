From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.grad-cam: init at 1.4.6
Date: Tue, 07 Feb 2023 23:30:21 +0000
Message-ID: <215197.c1421634105@nixpkgs.nixlore.dev>
In-Reply-To: <215197@nixpkgs.nixlore.dev>
References: <215197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215197#issuecomment-1421634105
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Why do we require an unstable version?
> 
> There aren't any tags or releases. This obviously makes it a bit annoying to depend on but it's a well-known and useful package.

Actually, this isn't right.  The releases only exist on PyPI, not Github.  Since there are no working tests, I'll switch to the PyPI version.
