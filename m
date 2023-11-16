From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Migrate existing usages of fixup_yarn_lock with fixup-yarn-lock from prefetch-yarn-deps
Date: Thu, 16 Nov 2023 01:48:36 +0000
Message-ID: <240174.c1813629690@nixpkgs.nixlore.dev>
In-Reply-To: <240174@nixpkgs.nixlore.dev>
References: <240174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240174#issuecomment-1813629690
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to be due to yarn not liking missing a commit hash in both the resolved URL and version spec here: https://github.com/docusealco/docuseal/blob/3c69430b947c1c1ea61e25ad9275b14df005a3c7/package.json#L10

I've got a fix for fixup-yarn-lock that I'll PR imminently
