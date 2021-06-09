From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autogen: fix patchelf invocation to remove generic build path from rpath
Date: Wed, 09 Jun 2021 01:36:08 +0000
Message-ID: <106758.r679132669@nixpkgs.nixlore.dev>
In-Reply-To: <106758@nixpkgs.nixlore.dev>
References: <106758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106758#pullrequestreview-679132669
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! This fixes the linked issue for me. Agree with Sandro that this should be rebased onto staging due to the quantity of linux rebuilds. Otherwise LGTM.

> I think we, who have to compile our systems [...] are, and forever will be, the red-headed step-children.

While I certainly wouldn't expect first-class support, I think there are enough of us out there that if we stick up for each other and nip these issues in the bud, we'll have a pretty good user experience. From what I've seen, issues like this are rare and fairly easy to patch around.
