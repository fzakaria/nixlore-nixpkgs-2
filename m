From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] glibcCross: use a libgcc built separately from gcc
Date: Tue, 15 Aug 2023 03:27:42 +0000
Message-ID: <247900.r1577921096@nixpkgs.nixlore.dev>
In-Reply-To: <247900@nixpkgs.nixlore.dev>
References: <247900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247900#pullrequestreview-1577921096
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Build successful, and it fixes the `mbuffer` issue. :tada: I tested it on my armv7l hardware (cross-compiled from x86_64) to be sure.

I'm also trying to cross-compile my whole armv7l system on this branch, but currently running into build failures on latest master (unrelated to this PR). I'll update if I get a successful build or run into any problems.

I spent some time reading through your commits. I'm not qualified to give these changes a critical review, but it generally looks good to me.

Thank you for your efforts on this and for looking after the core bits of nixpkgs!

Reviewed-by: Majiir <Majiir@users.noreply.github.com>
