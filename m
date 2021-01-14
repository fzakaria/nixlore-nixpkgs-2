From: "OmnipotentEntity" <OmnipotentEntity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] katago 1.6.1 -> 1.8.0
Date: Thu, 14 Jan 2021 06:44:49 +0000
Message-ID: <109339.c759963649@nixpkgs.nixlore.dev>
In-Reply-To: <109339@nixpkgs.nixlore.dev>
References: <109339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109339#issuecomment-759963649
X-GitHub-Login: OmnipotentEntity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not ready to merge.  Trying to figure out how to properly get a git revision from a tag.  What I have doesn't work currently, and what I had before ofborg doesn't like.

For reference I previous had `(builtins.fetchgit { url = "foo"; ref = "a tag"; }).rev`, but because it is impure ofborg doesn't like it.  And sha256 isn't supported by this function.
