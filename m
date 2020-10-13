From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] folly: 2019.11.11.00 -> 2020.09.28.00, fix build
Date: Tue, 13 Oct 2020 20:47:26 +0000
Message-ID: <99133.c707999906@nixpkgs.nixlore.dev>
In-Reply-To: <99133@nixpkgs.nixlore.dev>
References: <99133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99133#issuecomment-707999906
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, I think this builds fine on macos without jemalloc support. Maybe we can just add jemalloc to deps for linux only. Adding jemalloc to deps for 2019.11.11.00 causes similar failures, and I'm seeing some upstream issues related to this.
