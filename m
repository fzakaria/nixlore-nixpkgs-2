From: "J-Swift" <J-Swift@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vim plugins built with `vimUtils.buildVimPlugin` require a `pname` attribute
Date: Mon, 03 Oct 2022 13:57:53 +0000
Message-ID: <193903.c1265484669@nixpkgs.nixlore.dev>
In-Reply-To: <193903@nixpkgs.nixlore.dev>
References: <193903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193903#issuecomment-1265484669
X-GitHub-Login: J-Swift
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~I deleted a bunch of old plugins, so that got rid of some, then my "actual" plugins that got broke were:~

- ~rainbow_parentheses-vim~
- ~rust-vim~

EDIT: Well I feel dumb. This issue was because of my local plugin definitions which were using `name` but not `pname` (as mentioned by @MangoIV). Fixed my local expressions, but I definitely think this should be fixed upstream to warn instead of fail.
