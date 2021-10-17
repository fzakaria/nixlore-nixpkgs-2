From: "yizhepku" <yizhepku@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flameshot: 0.10.1 -> unstable-2021-10-17
Date: Sun, 17 Oct 2021 17:31:52 +0000
Message-ID: <141976.c945163957@nixpkgs.nixlore.dev>
In-Reply-To: <141976@nixpkgs.nixlore.dev>
References: <141976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141976#issuecomment-945163957
X-GitHub-Login: yizhepku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Have you asked upstream if they can make a new release? Alternatively, would it be possible to backport the patch to the released version?

I doubt they'll make a new release just for this, since it seems to only affact NixOS users. I could ask though.

Backporting the patch is possible but not straightforward, as the cmake option used in the second fix is newly added (not in v0.10.1) and needed to be backported as well. I would really prefer not to.
