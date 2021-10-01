From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainers/maintainers-list: add Matrix IDs
Date: Fri, 01 Oct 2021 19:22:46 +0000
Message-ID: <140136.c932492558@nixpkgs.nixlore.dev>
In-Reply-To: <140136@nixpkgs.nixlore.dev>
References: <140136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140136#issuecomment-932492558
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are those identifiers static or irrevocable? E.g. would it be possible for `@someuser:matrix.org` to move to `@foobar:matrix.org` and someone else to take control of `@foobar:matrix.org`?

And in that scenario, is there a backing identifier in Matrix used that shows `@foobar:matrix.org` is the same user as `@someuser:matrix.org`?

What I want to know is whether we need have a something like `githubId`, a `matrixId` using an actual immutable identifier.
