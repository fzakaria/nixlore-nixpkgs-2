From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv: let overrideAttrs accept attrset OR function
Date: Thu, 22 Jun 2023 12:22:12 +0000
Message-ID: <239005.c1602543274@nixpkgs.nixlore.dev>
In-Reply-To: <239005@nixpkgs.nixlore.dev>
References: <239005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239005#issuecomment-1602543274
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, that actually makes a lot of sense, because we're not really using the non-`builtins.isFunction` code path yet anyway.
So there's no immediate performance impact. That will come later when people actually use it. And it will still be insignificant, so this is not feasible to measure.
