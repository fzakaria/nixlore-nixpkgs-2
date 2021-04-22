From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixFlakes: enable flakes
Date: Thu, 22 Apr 2021 09:06:16 +0000
Message-ID: <120141.c824672912@nixpkgs.nixlore.dev>
In-Reply-To: <120141@nixpkgs.nixlore.dev>
References: <120141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120141#issuecomment-824672912
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think we should remove the `nixFlakes` attribute since it's no longer needed. Originally it was added because `nixFlakes` was a separate branch, but that's no longer the case.

The nixFlakes attribute is already mentioned in a lot of blog posts etc. For people who want to try flakes, removing the nixFlakes attribute would downgrade the UX even more.
We could just keep the nixFlakes attribute in there and in the future make it an alias for nix stable when flakes becomes stable.

> Maybe a case could be made for having a nix-experimental attribute that enables all the experimental features by default.

Whatever name we give this attribute, I would love to see a nix + flakes version that just works. Currently nix + flakes throws us back to the `works on my machine` situation where users have to care about configuring stuff manually.
