From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: update darwin sdk hashes
Date: Mon, 06 Feb 2023 13:02:55 +0000
Message-ID: <210449.c1419045070@nixpkgs.nixlore.dev>
In-Reply-To: <210449@nixpkgs.nixlore.dev>
References: <210449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210449#issuecomment-1419045070
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Is this blocked on anything? Are you trying to update the `fetch` to `fetchFromGithub`?
> 
> It was blocked by the changes in [community/community#46034](https://github.com/orgs/community/discussions/46034), which seems to be reverted now.

fetchFromGitHub and fetchzip hash the output of the archive not the archive itself so the change doesn't affect us
