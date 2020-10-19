From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix #98209. Test all agda packages
Date: Mon, 19 Oct 2020 10:15:42 +0000
Message-ID: <98214.c711986351@nixpkgs.nixlore.dev>
In-Reply-To: <98214@nixpkgs.nixlore.dev>
References: <98214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98214#issuecomment-711986351
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, we can't quite copy that workflow yet (see https://github.com/NixOS/nixpkgs/pull/87903 though for an initial idea how to do that). How about the easiest way, just make a set `allUnbrokenPackages`, document it, and we can remind people on PRs to build it locally in order to ensure that there are no breakages?
