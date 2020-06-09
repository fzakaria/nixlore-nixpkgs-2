From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sushi can't show videos
Date: Tue, 09 Jun 2020 14:44:34 +0000
Message-ID: <89922.c641344261@nixpkgs.nixlore.dev>
In-Reply-To: <89922@nixpkgs.nixlore.dev>
References: <89922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89922#issuecomment-641344261
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar that makes sense - it seems like I would like the bad and the ugly too.

How about a nixpkgs configuration setting that decides which plugin sets to load, and having plugins-base include them? That should make it backwards-compatible.
