From: "tomhoule" <tomhoule@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] prisma-engines: 4.11.0 -> 4.12.0
Date: Wed, 29 Mar 2023 07:48:40 +0000
Message-ID: <223700.c1488103246@nixpkgs.nixlore.dev>
In-Reply-To: <223700@nixpkgs.nixlore.dev>
References: <223700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223700#issuecomment-1488103246
X-GitHub-Login: tomhoule
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't relate directly to this PR, but I don't understand why we have a committed Cargo.lock in nixpkgs now, it wasn't the case until very recently and I didn't get a notification when that happened. Git blame points to 0f2c778f2 but that's not super helpful. Does anybody have more context?

Otherwise the PR looks good to me. You might want to update nodePackages.prisma too.
