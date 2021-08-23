From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pynacl: fix cross compilation
Date: Mon, 23 Aug 2021 20:14:33 +0000
Message-ID: <135447.c904089048@nixpkgs.nixlore.dev>
In-Reply-To: <135447@nixpkgs.nixlore.dev>
References: <135447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135447#issuecomment-904089048
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I won't have time this week for doing a larger PR

Thats okay. It is only cross compile which is not super important at this point in time.

> but what are my options for doing a large scale PR? Find every mention and fix it manually?

Or most cases where it is wrong and is easily fixed. We can either leave comments on more complex cases or leave them untouched for now.

> Find every wrong declaration and open a tracking issue, pinging the maintainers? Or can I fully automate it, including testing?

I think we can do one treewide commit or one commit per package in one PR. I don't think we need to wait for maintainer feedback. If there are other issues which prevent the package from cross compiling it might be good to do a separate PR.
