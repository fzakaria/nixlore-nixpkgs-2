From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zig: fix index out of bounds reading RPATH
Date: Tue, 16 Aug 2022 06:21:52 +0000
Message-ID: <186889.c1216196206@nixpkgs.nixlore.dev>
In-Reply-To: <186889@nixpkgs.nixlore.dev>
References: <186889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186889#issuecomment-1216196206
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, makes sense. (Semi-related: how did you generate this patch? Did you cherry-pick, and then `git format-patch` (while removing the cherry-pick description)? Although I don't think you ran that exact command since that would change the date and such.)

Since this patch references a commit that only exists on your local branch, perhaps it would be best to do something like a plain `git diff`? I think changing the commit in the patch might be a bad idea, since the original author didn't write that diff... not sure.
