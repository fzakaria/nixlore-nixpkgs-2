From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtwayland: declare proper `app_id` for wrapped executables
Date: Fri, 24 Dec 2021 20:14:47 +0000
Message-ID: <150262.c1000925482@nixpkgs.nixlore.dev>
In-Reply-To: <150262@nixpkgs.nixlore.dev>
References: <150262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150262#issuecomment-1000925482
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We probably want to consider adding a "libQtNixOS" thing, even if it's a header-only library, where we can implement these kind of things once.

This is the implementation in kwin:

 - https://github.com/NixOS/nixpkgs/blob/17336f60ffafb332cf27c9d8dd6e0aed54a95167/pkgs/desktops/plasma-5/kwin/0001-NixOS-Unwrap-executable-name-for-.desktop-search.patch#L53-L59

I figure it would be best if we can at least sync-up the implementation. This one has been reviewed by @ttuegel.

**Note**: I have not comparatively "reviewed" your implementation. I'm not a C/C++/Qt expert, so I don't know which one would be "best". I'm only bringing up my concern over multiple implementations of the same concept starting to spring up left and right in the Qt/Plasma ecosystem
