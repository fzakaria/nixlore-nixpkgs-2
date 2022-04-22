From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] invidious: unstable-2022-03-16 -> unstable-2022-05-04
Date: Fri, 22 Apr 2022 12:23:13 +0000
Message-ID: <167195.c1106461486@nixpkgs.nixlore.dev>
In-Reply-To: <167195@nixpkgs.nixlore.dev>
References: <167195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167195#issuecomment-1106461486
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While I can't reproduce the CI failure from this PR's commit directly, I can reproduce it after a merge with master, which I think ofborg does automatically. No idea why it fails but it you should be able to bisect it: c418d051908a692ec69960fc09c2cb70e6c570e3 (current PR base) works, but e9d8ace0ae0466f59419bca4dffa4dd433e899c3 (current master) breaks
