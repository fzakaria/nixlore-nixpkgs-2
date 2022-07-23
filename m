From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidStudioPackages: add update script
Date: Sat, 23 Jul 2022 20:04:01 +0000
Message-ID: <182128.c1193181403@nixpkgs.nixlore.dev>
In-Reply-To: <182128@nixpkgs.nixlore.dev>
References: <182128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182128#issuecomment-1193181403
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I know what the changes were (actually, I missed the `version` change) since I had the context of the PR title/commit message, but any onlooker in the future is going to have to go through the same process of looking through every line to see what's a formatting change and what isn't. If the formatting changes have to be made, I propose they go in a separate commit to avoid this confusion.

I do personally disagree for trivial commits like these, where the only functional changes are already explained in the commit/PR title as you described already. Seeing how you could easily find the actual diff based on context, I think others can as well. 

I do wonder, to what extent do you think this applies? A huge percentage of PRs make formatting changes in the same commit as functional changes. I think that if we required all of those to seperately commit formatting related stuff we would have a _lot_ of history bloat.

Do not get me wrong though, for big PRs functionally touching multiple things I do believe it'd be better to split up the commits as you said. I'm just not sure it applies here.
