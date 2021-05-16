From: "ThibautMarty" <ThibautMarty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] paperless-ng: init at 1.4.5
Date: Sun, 16 May 2021 10:39:03 +0000
Message-ID: <123046.c841799090@nixpkgs.nixlore.dev>
In-Reply-To: <123046@nixpkgs.nixlore.dev>
References: <123046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123046#issuecomment-841799090
X-GitHub-Login: ThibautMarty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a thought: how about using services.paperless instead of services.paperless-ng? If I understood correctly the services are not intended to be run in parallel (same data directory, same port, etc. and more importantly same *service*). Even if it is possible, that would be a corner case I guess.

Are people expected to use the old paperless? Are the modules interfaces similar?

If the answers are no and yes, we could use the paperless-ng module+package if system.stateVersion is new enough. Just like a database engine update needing migration.
