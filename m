From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia: Add Reverse Prime Sync
Date: Fri, 02 Sep 2022 14:55:44 +0000
Message-ID: <165188.c1235600937@nixpkgs.nixlore.dev>
In-Reply-To: <165188@nixpkgs.nixlore.dev>
References: <165188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165188#issuecomment-1235600937
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @thiagokokada are you more experienced on the linking/library side and could try something?

In my opinion, as long as this PR doesn't break the other use cases I am fine of merging it as-is even with its known issues. Merging it to `master` has the advantage that more folks can try and know that this exist, and someone eventually with more knowledge can try to fix the issues.

But to do so, I think this PR needs a rebase and a few fixes first.
