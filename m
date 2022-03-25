From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fetchpatch: add `relative`
Date: Fri, 25 Mar 2022 09:39:53 +0000
Message-ID: <165327.c1078831883@nixpkgs.nixlore.dev>
In-Reply-To: <165327@nixpkgs.nixlore.dev>
References: <165327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165327#issuecomment-1078831883
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I look at the package changes. It looks like the goal was to move from `stripLen`` to `relative` where it simplifies things, but commit messages contain no indication why `includes` parameters were removed. Weere they checked to be redundant?
