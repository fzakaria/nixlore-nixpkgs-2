From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wlroots, sway: make xwayland optional
Date: Sun, 17 Oct 2021 11:25:28 +0000
Message-ID: <141283.c945095733@nixpkgs.nixlore.dev>
In-Reply-To: <141283@nixpkgs.nixlore.dev>
References: <141283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141283#issuecomment-945095733
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should we have a variant NixOS test for this?

I think that'd be a bit overkill, right now only a few adventurous people will try to run without Xwayland. Many programs (anything based on gtk2, Java) will not work.
