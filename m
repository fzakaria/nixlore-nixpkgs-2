From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add python packages: pyensembl and its dependencies, gffutils
Date: Wed, 03 Jun 2020 23:18:22 +0000
Message-ID: <89213.c638509956@nixpkgs.nixlore.dev>
In-Reply-To: <89213@nixpkgs.nixlore.dev>
References: <89213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89213#issuecomment-638509956
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

with --rebase, there shouldn't be a merge commit.

And it looks like you pulled in master. Assuming the merge is the main culprit, you could do `git reset HEAD^ --hard` but, I'm not sure exactly what you've done.

If all else failes, you could cherry pick the commits into a new branch and just push that
