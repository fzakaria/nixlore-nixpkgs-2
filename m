From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.wxPython_4_0: remove unused dependencies
Date: Thu, 06 Aug 2020 17:10:47 +0000
Message-ID: <94108.c670059622@nixpkgs.nixlore.dev>
In-Reply-To: <94108@nixpkgs.nixlore.dev>
References: <94108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94108#issuecomment-670059622
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some more thought, I decided to remove my last change (adding the propagated dependencies from `requirements.txt`). These are not new dependencies, so they have probably already been added to downstream packages where needed, and I don't see a reason to change that as part of this PR.

I believe this PR is ready to be merged.
