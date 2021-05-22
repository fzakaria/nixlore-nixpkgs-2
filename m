From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Revert nixExperimental / nixFlakes changes and deprecate nixFlakes attribute
Date: Sat, 22 May 2021 05:50:35 +0000
Message-ID: <123898.c846355425@nixpkgs.nixlore.dev>
In-Reply-To: <123898@nixpkgs.nixlore.dev>
References: <123898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123898#issuecomment-846355425
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm sorry for the inconvenience this might have caused. My intention was not to undermine upstream, just to improve usability.

Though I have a question for you @roberth.
If a maintainer of chromium requests our `ungoogled-chromium` package to  be removed because it does not reflect the status quo of the upstream project, will we remove `ungoogled-chromium` from our package set?
I guess we would not. It is open source and we're free to create modified packages to fulfill the needs of our community.

I don't want to say we should not remove nixFlakes. I understand that it might cause wrong expectations, as I took an existing attribute and changed its meaning.
But if your general stance is that upstream should be entitled to dictate downstream modifications of their software, I find that questionable.

If some members of the community benefit of a modified package, it should be legitimate to have a discussion about it.

There were concerns about wrong expectation. Those could also have been solved for example by changing the packages description or changing the attribute to something like `unstableNixWithFlakes` to make it very clear that this variation is still unstable.
