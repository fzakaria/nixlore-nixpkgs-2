From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] compsize: use upstream's installer
Date: Wed, 24 Mar 2021 15:21:33 +0000
Message-ID: <117438.c805916479@nixpkgs.nixlore.dev>
In-Reply-To: <117438@nixpkgs.nixlore.dev>
References: <117438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117438#issuecomment-805916479
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One of the benefits of using a common formatter is that since everybody's code is formatted the same way, you're getting fewer conflicts. That's correct. However, all the code needs to be formatted by the tool in order for that to apply which it currently isn't.

Exactly. That's why it might be better to remove for now. Having bits and pieces of formatting is just noise in the commit at this point. If nixpkgs-fmt was currently being used tree wide, I would say it's more acceptable since it should have been conforming and wasn't. Even at that time, I'd probably still recommend it be put in a separate commit.
