From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove empty go vendor hashes
Date: Sat, 21 Jan 2023 23:06:39 +0000
Message-ID: <211962.c1399350603@nixpkgs.nixlore.dev>
In-Reply-To: <211962@nixpkgs.nixlore.dev>
References: <211962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211962#issuecomment-1399350603
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Don't think that should be go specific, treewide check maybe?

that sounds like a cool idea, but I'm just not sure how this can be implemented without breaking things like `emptyDirectory`

> We already do for other vendor cases so it would be consistent.

This could be our end goal we should definitely start with a warning before committing to a hard error
