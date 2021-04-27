From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Automatically formatting nixpkgs
Date: Tue, 27 Apr 2021 13:10:40 +0000
Message-ID: <120832.c827594745@nixpkgs.nixlore.dev>
In-Reply-To: <120832@nixpkgs.nixlore.dev>
References: <120832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120832#issuecomment-827594745
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is also definitely something to be said for re-formatting all at once. It would make it easy to have an [`.git-blame-ignore-revs`](https://www.moxio.com/blog/43/ignoring-bulk-change-commits-with-git-blame) file to look past that commit when needed rather than having either inconsistent standards across nixpkgs or having a million billion tiny shard commits that format one file each

EDIT: The commit message for the reformat commit should probably explain "hey, if you're seeing this commit pop up in `blame`, run `git config blame.ignoreRevsFile .git-blame-ignore-revs` to hide it in the future". There should definitely be a lot of scrutiny on this commit message, since it's impossible to change in the future. Of course, this still breaks blame in github's web interface, but it should work with all local tools.
