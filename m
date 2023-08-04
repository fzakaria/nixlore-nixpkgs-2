From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Insufficient identifier for ruby
Date: Fri, 04 Aug 2023 02:43:23 +0000
Message-ID: <160103.c1664895042@nixpkgs.nixlore.dev>
In-Reply-To: <160103@nixpkgs.nixlore.dev>
References: <160103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160103#issuecomment-1664895042
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry @toonn - totally missed that comment. Yes, that's about the summary of it - with the extra detail that the number depends on the kernel really, which is not controlled by nixpkgs and is likely going to have a mismatch with hydra, so the cached package downloads are... probably always going to be weird?

I've learned much more about nixpkgs since raising this issue and I'm not sure that's really solvable as a general case. Maybe we just need to accept that the bundling helpers should tell you "add a `ruby` platform, because specific darwin versions will be broken unless you're building for yourself"?
