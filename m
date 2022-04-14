From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc/md-to-db.sh: consistent pandoc version
Date: Thu, 14 Apr 2022 12:26:05 +0000
Message-ID: <168598.c1099131762@nixpkgs.nixlore.dev>
In-Reply-To: <168598@nixpkgs.nixlore.dev>
References: <168598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168598#issuecomment-1099131762
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have no real suggestion tbh. Something that would be nice (but I don't know if there would be any other consumers) could be to define something like `lib.versions.currentStable` (?) and use that for this pin and other pins.

Also, to make my statements more clear: While I don't like this PR 100%, I don't want to block it from being merged. As you said, it's not relevant to have the newest pandoc version for building the manual, I also want to prevent nixpkgs from being pinned and kept at an old release because changes tend to stack up over multiple releases and switching 4 releases or so in one commit is a lot more painful than going with every release and only fixing the small issues that pop up.
