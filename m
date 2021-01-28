From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mark: init at version 3.5
Date: Thu, 28 Jan 2021 15:19:24 +0000
Message-ID: <110996.r578434313@nixpkgs.nixlore.dev>
In-Reply-To: <110996@nixpkgs.nixlore.dev>
References: <110996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110996#pullrequestreview-578434313
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at their Makefile, there's a way to embed the version in the binary by passing `-X main.version=${version}` as ldflags. I'm afk so I don't have the syntax at hand, you can grep nixpkgs for ldflags in files that also has buildGoModule to find an example; Once you get it done, ask mark to display its version to double check that it worked.
