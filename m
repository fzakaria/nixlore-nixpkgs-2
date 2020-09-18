From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Improved module errors
Date: Fri, 18 Sep 2020 18:06:06 +0000
Message-ID: <98155.c695009846@nixpkgs.nixlore.dev>
In-Reply-To: <98155@nixpkgs.nixlore.dev>
References: <98155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98155#issuecomment-695009846
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @edolstra `toPretty` doesn't recurse into derivations, those are just printed as shown above. Though I'll think about maybe adding a recursion and element limit to `toPretty`.

Check it out:

https://github.com/NixOS/nixpkgs/blob/93fd4b5c6c7875188390da8a336cca41d55ecb06/lib/debug.nix#L88-L109
