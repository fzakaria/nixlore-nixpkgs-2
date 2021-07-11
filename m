From: "waxlamp" <waxlamp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add a fourth hint for `nix run`
Date: Sun, 11 Jul 2021 20:39:29 +0000
Message-ID: <117842.c877857845@nixpkgs.nixlore.dev>
In-Reply-To: <117842@nixpkgs.nixlore.dev>
References: <117842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117842#issuecomment-877857845
X-GitHub-Login: waxlamp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't like this change. I'd much rather see this warning instruct people on how to do the right thing with pure-eval, rather than just encouraging more indirect overriding of internal behavior.
> 
> I can see it now - someone will do this and then wind up including more impurity than they'd wanted to and then being confused why allowing unfree with `--impure` is somehow causing overlays to be loaded, etc.

I'm getting a lot of conflicting advice on this PR and would like some help in knowing which direction is best for everyone. For my part, I found the existing help text to be both unhelpful and, after diving into things, inaccurate, so I was trying to improve both aspects in the way that minimally made me able to function.

I'm not aware in general of how to "do the right thing with pure-eval"; would you mind pointing me towards some resources that explain it? Related request: would you mind prompting me towards what sort of help text you think would be better?

If we could form some consensus on this, I think that would be great. As it stands, I don't have enough knowledge to understand how best to improve the error message here.

Thanks everyone!
