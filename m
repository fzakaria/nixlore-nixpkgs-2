From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Json Query-All fails on MacOS
Date: Wed, 21 Oct 2020 19:12:23 +0000
Message-ID: <101094.c713816402@nixpkgs.nixlore.dev>
In-Reply-To: <101094@nixpkgs.nixlore.dev>
References: <101094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101094#issuecomment-713816402
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well... a misunderstanding of some kind.

It doesn't matter how you get the commit.  If it's the same commit, so you'll still get the same files and thus the same error.  It's an old commit (I see author and commit dates from April).  And yes, the expressions in that commit were apparently broken &ndash; but they were fixed later so I can't see what else to do about it here.

EDIT: we could perhaps discuss how to mitigate merging similar commits in future, but at this point that sounds more like a topic for a separate thread and I don't expect it would really help you with what you're doing right now.
