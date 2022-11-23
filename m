From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] all-packages.nix: reorder git-and-tools expressions
Date: Wed, 23 Nov 2022 20:51:06 +0000
Message-ID: <202465.c1325644428@nixpkgs.nixlore.dev>
In-Reply-To: <202465@nixpkgs.nixlore.dev>
References: <202465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202465#issuecomment-1325644428
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> They will all stay in the top-level - but transparently, using inherit (recurseIntoAttrs <path to git and tools>) <the git tools>.

Frankly I think this is a waste of time and effort, strong no from me.

(And I don't mean just your time and effort in making these PRs, I also mean everyone else's who has to deal with it in the future)
