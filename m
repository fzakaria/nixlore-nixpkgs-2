From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking] Review package examples from manual
Date: Tue, 17 Sep 2024 15:26:26 +0000
Message-ID: <253291.c2356239487@nixpkgs.nixlore.dev>
In-Reply-To: <253291@nixpkgs.nixlore.dev>
References: <253291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253291#issuecomment-2356239487
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Most of them are using `rec` instead of the `finalAttrs` pattern (I'm not sure what it's formally called), see

For what it's worth, I think part of the problem is that many builders still do not support explicitly-recursive attrsets.

#234651 introduces helpers which would make it much easier to support the pattern in all builders, FWIW
