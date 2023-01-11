From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6.qtbase: fix the libexecdir in the pkg-config config file
Date: Wed, 11 Jan 2023 00:44:27 +0000
Message-ID: <210134.c1378086943@nixpkgs.nixlore.dev>
In-Reply-To: <210134@nixpkgs.nixlore.dev>
References: <210134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210134#issuecomment-1378086943
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There are a few other .pc files from qtbase, aren't they affected by this?

None of the other modules have a libexec separately moved to the dev output and also don't override the .pc file. So it's just qtbase afaik. But I'm also not knowledgeable enough to confidently say for sure
