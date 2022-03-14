From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] prometheus-cpp: 0.9.0 -> 1.0.0
Date: Mon, 14 Mar 2022 17:12:05 +0000
Message-ID: <163695.c1067077535@nixpkgs.nixlore.dev>
In-Reply-To: <163695@nixpkgs.nixlore.dev>
References: <163695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163695#issuecomment-1067077535
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ready for review -- I've re-vendored `prometheus-cpp` while we wait for upstream to decide on whether or not they'll upgrade to prometheus-cpp 1.0.0. At that point, we can probably revert `proxysql: use vendored prometheus-cpp`.

---

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built:

- civetweb
- minetestserver
- prometheus-cpp
- proxysql
