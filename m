From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release-cross.nix: nixCrossStatic: do not burden *-darwin builders
Date: Tue, 03 Jan 2023 09:32:28 +0000
Message-ID: <208856.c1369553640@nixpkgs.nixlore.dev>
In-Reply-To: <208856@nixpkgs.nixlore.dev>
References: <208856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208856#issuecomment-1369553640
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat if you want to manually intervene and cancel those two jobs on Hydra, go for it.  They're going to bootstrap an entire cross-compilation chain, so they will be really big jobs.

Sorry about this.  I should have realized this would happen when I submitted the PR.
