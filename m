From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Adds Haskell generic builder argument modifier
Date: Fri, 29 Jan 2021 00:28:57 +0000
Message-ID: <109059.c769488861@nixpkgs.nixlore.dev>
In-Reply-To: <109059@nixpkgs.nixlore.dev>
References: <109059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109059#issuecomment-769488861
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just as a final point of follow-up, what's the procedure for making sure this gets backported to the release-20.09 branch (if that's possible)?

Oh yeah, sorry I had forgot that you originally wanted this on 20.09.  There is no real formal process.  Could you `git cherry-pick -x` this commit against the `release-20.09` branch and open a PR?
