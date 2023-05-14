From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pahole: patch to force single-threaded mode if reproducibility is desired
Date: Sun, 14 May 2023 04:04:49 +0000
Message-ID: <231768.c1546801373@nixpkgs.nixlore.dev>
In-Reply-To: <231768@nixpkgs.nixlore.dev>
References: <231768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231768#issuecomment-1546801373
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot for the insightful review, I've updated this PR:
- Comment in the patch updated to mention it's forcing single-threaded mode, not just changing the default.
- Commit message is updated to match.
- Commit message also mentions that the issue comes from user (in this case the Linux kernel build scripts) using -j or -jN.
