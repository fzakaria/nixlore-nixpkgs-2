From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Linux bump default LLVM to 11
Date: Tue, 11 Jan 2022 18:12:36 +0000
Message-ID: <142593.c1010231064@nixpkgs.nixlore.dev>
In-Reply-To: <142593@nixpkgs.nixlore.dev>
References: <142593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142593#issuecomment-1010231064
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, even `staging-next` -> `master` merges don't target zero regressions, though it's nice when they get very low.  If it's like 23 and nothing important stands out, I think it's OK to merge to `staging` and a further round of reduction can be done during `staging-next` builds.
