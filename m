From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.types.stringLike: init
Date: Thu, 21 Sep 2023 09:58:47 +0000
Message-ID: <256353.c1729250125@nixpkgs.nixlore.dev>
In-Reply-To: <256353@nixpkgs.nixlore.dev>
References: <256353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256353#issuecomment-1729250125
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> coerce using `toString`?

I'd expect a string interpolation instead. Path values are generally turned into store paths first.

EDIT: in the context of `str`. `stringLike` should probably preserve the definition value, unchanged.
