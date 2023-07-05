From: "ralismark" <ralismark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support/release: deprecate phases
Date: Wed, 05 Jul 2023 02:34:15 +0000
Message-ID: <216060.c1620932559@nixpkgs.nixlore.dev>
In-Reply-To: <216060@nixpkgs.nixlore.dev>
References: <216060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216060#issuecomment-1620932559
X-GitHub-Login: ralismark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think I'm the right person to review this, but I'm not really sure who is. This function seems related to making channels with hydra specifically.

This seems to have been added by @ericsagnes in this PR, and not really touched since:

- https://github.com/NixOS/nixpkgs/pull/17681

There's also [only around 32 usages on github](https://github.com/search?q=releaseTools.channel&type=code).
