From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv: 0.33 -> 0.33.1 (security fix)
Date: Tue, 06 Apr 2021 08:45:14 +0000
Message-ID: <118639.c813945998@nixpkgs.nixlore.dev>
In-Reply-To: <118639@nixpkgs.nixlore.dev>
References: <118639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118639#issuecomment-813945998
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The thing is, I would've expected that initiative from either the merger (i.e. you) or @cript0nauta since 20.09 seems also affected by this, but worries, IIRC the backporting guidelines aren't 100% clear on this :) 

If you'd like to take care of this, you could do

* Check if 0.33 is a release with lots of breaking changes (if not, we can just go to 0.33.1 on 20.09) or try to identify the patch with the fix and try to apply it to 0.32 on 20.09
* How to file a backport is described in https://nixos.org/manual/nixpkgs/stable/#submitting-changes-stable-release-branches. If you're not entirely confident on how do this, I'd suggest to not push directly to release-20.09, but open a PR against it.

In case you're unsure about this (in the future for instance), it's always fine to either ask the package maintainers (or the contributor who opened the PR) whether or not to backport or ask the NixOS/backports group for assistance.

Does this answer your question? :)
