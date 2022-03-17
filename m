From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] programs.ssh.knownHosts.<name>.hostNames -> extraHostNames
Date: Thu, 17 Mar 2022 02:54:37 +0000
Message-ID: <155517.c1070003000@nixpkgs.nixlore.dev>
In-Reply-To: <155517@nixpkgs.nixlore.dev>
References: <155517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155517#issuecomment-1070003000
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

not sure reverting is necessary, but perhaps undoing the deprecation and warning would be an option? the old usage of attrs as names without semantics is still possible if you set `hostNames`. we're not sure how common it is to configure multiple keys for a host. if it's not a very common thing it's probably a nice convenience to have that default.
