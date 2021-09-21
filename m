From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Provide NSS modules globally, make nscd unnecessary
Date: Tue, 21 Sep 2021 15:19:49 +0000
Message-ID: <138178.c924092669@nixpkgs.nixlore.dev>
In-Reply-To: <138178@nixpkgs.nixlore.dev>
References: <138178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138178#issuecomment-924092669
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm very happy to see this picked up again.

Minor [wording improvements](https://github.com/erikarvstedt/nixpkgs/commits/remove-nscd-ea).

You've copied the additions to `rl-2111.section.md` to the commit message, which forces reviewers to read and compare both texts. I'd replace the commit message text with:
```
See the text added to `rl-2111.section.md` for further details.
```

Nit: I'd remove the formatting changes from `[]` to `[ ]`. `[]` is much more common in nixpkgs (11416 vs. 2784 instances) and in the manuals. I'd defer this issue to another PR/discussion and then do a treewide reformatting.
