From: "jbgosselin" <jbgosselin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.aenum: 3.1.12 -> 3.1.15
Date: Wed, 16 Aug 2023 15:54:21 +0000
Message-ID: <241853.r1580947338@nixpkgs.nixlore.dev>
In-Reply-To: <241853@nixpkgs.nixlore.dev>
References: <241853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241853#pullrequestreview-1580947338
X-GitHub-Login: jbgosselin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I really think we need to lock the aenum dependency on the okta python sdk.
Commenting the tests out make them pass but there is a reason they are not passing.
I see there is a PR on the okta repo that lock aenum dependency https://github.com/okta/okta-sdk-python/pull/366/files#diff-60f61ab7a8d1910d86d9fda2261620314edcae5894d5aaa236b821c7256badd7 we should do the same here and keep the commented out tests.
If we merge this PR as is, it will break the okta python package and potentially its dependencies.
