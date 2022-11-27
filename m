From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27: mark as vulnerable/insecure
Date: Sun, 27 Nov 2022 19:06:28 +0000
Message-ID: <201859.c1328318592@nixpkgs.nixlore.dev>
In-Reply-To: <201859@nixpkgs.nixlore.dev>
References: <201859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201859#issuecomment-1328318592
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are several important ones there; Apache Cassandra, Gradle 5 & 6, jdk11/openjdk11, mongodb, pypy 3 (all 3.y).

Also I don´t think this meets the current backport criteria ( https://github.com/NixOS/nixpkgs/blob/789ff185a9ea20b5b0f306907eaf6409c1a1d830/CONTRIBUTING.md#criteria-for-backporting-changes ):

> Anything that does not cause user or downstream dependency regressions can be backported.
