From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add updater script for `xorg.*` packages
Date: Mon, 23 Oct 2023 09:16:41 +0000
Message-ID: <207978.c1774765231@nixpkgs.nixlore.dev>
In-Reply-To: <207978@nixpkgs.nixlore.dev>
References: <207978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207978#issuecomment-1774765231
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If we look at the past history for the last year it was updated 46 times:

It's not that much considering it contains more than 200 packages. I didn't make a histogram, but it looks like most of the updates are coming from a few actively developed libraries.
Wouldn't it be easier to split out those on a needs basis?

> It spreads a package definition over multiple files
> Existing tooling does not know how to update it automatically.

Agreed, but again, only a few of these packages requires overrides and/or frequent updates.
