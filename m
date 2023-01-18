From: "GeopJr" <GeopJr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] crystal: 1.2 -> 1.7
Date: Wed, 18 Jan 2023 00:41:24 +0000
Message-ID: <195606.c1386294308@nixpkgs.nixlore.dev>
In-Reply-To: <195606@nixpkgs.nixlore.dev>
References: <195606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195606#issuecomment-1386294308
X-GitHub-Login: GeopJr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How did you manage?

Quite the rabbit hole - I was trying to find more info on `was built for newer macOS version (10.12) than being linked (10.11)` on this repo, searching `10.12` brought me to this issue: https://github.com/NixOS/nixpkgs/issues/101229 and after reading the comments and linked PRs I saw that zig and go used it so I gave it try (didn't expect it to fix the x86_64 darwin issue)!

> I think is not critical and it would be great if we have a non-broken crystal in nixpkgs

Awesome! I'll run a review to see if anything is broken on 1.7.1 and then try to move this forward!
