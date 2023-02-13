From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Migrate modules docs to markdown
Date: Mon, 13 Feb 2023 11:21:44 +0000
Message-ID: <175586.c1427773449@nixpkgs.nixlore.dev>
In-Reply-To: <175586@nixpkgs.nixlore.dev>
References: <175586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175586#issuecomment-1427773449
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's done when "mdDoc" is the default behavior of the `description` field. I don't think we're already in a position where we can do that, are we? `literalDocBook` hasn't been deprecated in the latest release yet, so the next release should still support it, but considering that the alternative, `lib.mdDoc`, is already available in all releases, we can remove proper support for docbook in `master` after the 23.05 branch-off.

> 4\. Switch the default to markdown, remove the `lib.docMD` calls.
