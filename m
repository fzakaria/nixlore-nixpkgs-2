From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.cachelib: 0.8.0 -> 0.9.0
Date: Mon, 27 Jun 2022 22:10:36 +0000
Message-ID: <179280.c1167967484@nixpkgs.nixlore.dev>
In-Reply-To: <179280@nixpkgs.nixlore.dev>
References: <179280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179280#issuecomment-1167967484
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also, looks like the test sleep for a second, and then test that roughly a second went by. On overloaded systems, this will obviously cause delays longer than a second.
