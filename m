From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ankisyncd-rs: add package for anki-sync-server-rs
Date: Sat, 03 Jun 2023 23:23:27 +0000
Message-ID: <224366.c1575258574@nixpkgs.nixlore.dev>
In-Reply-To: <224366@nixpkgs.nixlore.dev>
References: <224366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224366#issuecomment-1575258574
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry I hadn't noticed your reply (and been rather busy so didn't check).

I've just:
 - rebase, resolving the merge conflict (python version using anki submodule, irrelevant for this PR)
 - moved the release notes section from 2305 to 2311 -- that'll give people plenty of time to test on unstable, better than getting this in just before the release anyway.
 - updated the description wording as suggested, thanks!
 - updated version to 1.1.3 which was released last month; unfortunately the release notes aren't quite clear what these bring... but upon checking there is exactly no change for us, it's only updates to the build script (changes such as using musl instead of glibc in their binary release); this update is just so we won't get a semi-automatic update PR immediately after this gets merged.
