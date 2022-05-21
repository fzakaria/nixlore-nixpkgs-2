From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsi686Linux.gdb: fix formatting for 32-bit systems
Date: Sat, 21 May 2022 20:05:38 +0000
Message-ID: <173844.c1133761476@nixpkgs.nixlore.dev>
In-Reply-To: <173844@nixpkgs.nixlore.dev>
References: <173844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173844#issuecomment-1133761476
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- We most likely want some fix for 32-bit gdb on `staging-next` already &ndash; that's going to 22.05, contrary to current `staging`.
- Perhaps the fix could be conditional at this very moment, as I don't like delaying the release process.
- Why did you choose for this instead of fixing by the patch when you've written it already?  (I might find some time to review the patch a bit in that case, too.)
