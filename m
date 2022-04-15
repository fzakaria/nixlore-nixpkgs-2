From: "rrix" <rrix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python39Packages.apsw` fails to build
Date: Fri, 15 Apr 2022 20:33:13 +0000
Message-ID: <167626.c1100381167@nixpkgs.nixlore.dev>
In-Reply-To: <167626@nixpkgs.nixlore.dev>
References: <167626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167626#issuecomment-1100381167
X-GitHub-Login: rrix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> broken somehow by this: [ac90f42](https://github.com/NixOS/nixpkgs/commit/ac90f4238934a643f1858855223a59c525c97828)

that includes a pytest 6->7 bump, I can't say I'm surprised. I spent a week tracking down an incompatibility in a transitive dependency last week due to pulling in pytest 7 somewhere in a personal project.
