From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-generic-builder: support badPlatforms
Date: Sun, 27 Jun 2021 14:53:50 +0000
Message-ID: <128318.c869176275@nixpkgs.nixlore.dev>
In-Reply-To: <128318@nixpkgs.nixlore.dev>
References: <128318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128318#issuecomment-869176275
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh, I can find 0 documentation on the `badPlatforms` field.

For convenience I am pasting from `lib/meta.nix`.
```
      A package is available on a platform if both
        1. One of `meta.platforms` pattern matches the given platform.
        2. None of `meta.badPlatforms` pattern matches the given platform.
```
In this light, this change looks completely sane.
