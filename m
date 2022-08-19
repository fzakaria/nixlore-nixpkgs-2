From: "elliottslaughter" <elliottslaughter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] terra: 1.0.4 -> 1.0.5
Date: Fri, 19 Aug 2022 19:57:33 +0000
Message-ID: <187065.c1221047539@nixpkgs.nixlore.dev>
In-Reply-To: <187065@nixpkgs.nixlore.dev>
References: <187065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187065#issuecomment-1221047539
X-GitHub-Login: elliottslaughter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yay, Darwin is passing again: https://logs.nix.ci/?key=nixos/nixpkgs.187065&attempt_id=1d95acaa-b19a-44ac-a5e5-b83c6cb1577a

It is a little strange though, now I'm seeing this in AArch64 Linux: https://logs.nix.ci/?key=nixos/nixpkgs.187065&attempt_id=a0dd5c35-2201-4f33-be0c-bb3c13c1cc3f

I think this may be an intermittent error because I saw that in my last push (when I cleaned up the commits) for Darwin x86_64 too, and it went away without any changes on my end. The branch before my rebase (which I confirmed to be identical to post-rebase via `git diff`) passed all three platforms.

Or if you want to try the run again, I can rebase. Let me know.

But on my end this all looks good now.
