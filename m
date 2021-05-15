From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Libwebsockets: add and use 4.2.0 as default
Date: Sat, 15 May 2021 18:36:13 +0000
Message-ID: <123137.c841706083@nixpkgs.nixlore.dev>
In-Reply-To: <123137@nixpkgs.nixlore.dev>
References: <123137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123137#issuecomment-841706083
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was already wondering if I should keep around all those old versions. Thanks for pushing me over the edge to do so :). Mosquitto compiles fine with libwebsockets 4.2, so we can bump that one / move to the default version and then remove all the 3.x series, I think. Will prepare a PR for that.
