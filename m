From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lowdown: Split out "bin" and "man" outputs
Date: Fri, 04 Sep 2020 14:03:23 +0000
Message-ID: <97070.c687165449@nixpkgs.nixlore.dev>
In-Reply-To: <97070@nixpkgs.nixlore.dev>
References: <97070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97070#issuecomment-687165449
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We [discussed this originally](https://github.com/NixOS/nixpkgs/pull/94225#discussion_r462955750).

The decision was in the end to keep the man pages in the `bin` and `dev`/`lib` outputs respectively, since the man pages don't take up a lot of space and it's more convenient this way. Also a package with 5 outputs which lowdown would become then would be kinda confusing I suppose…
