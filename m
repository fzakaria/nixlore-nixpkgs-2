From: "avakhrenev" <avakhrenev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redpanda: 22.3.13 -> 23.1.1
Date: Fri, 10 Mar 2023 09:25:16 +0000
Message-ID: <220193.c1463515084@nixpkgs.nixlore.dev>
In-Reply-To: <220193@nixpkgs.nixlore.dev>
References: <220193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220193#issuecomment-1463515084
X-GitHub-Login: avakhrenev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Received a ping, I see that `redpanda-server` is failed to build.

There are a couple of dependencies missing namely `libxml2` (see redpanda-data/redpanda#8380) and `re2`), plus `seastar` needs to be updated to `v23.1.x` branch.

I hope to fix it over weekend.
