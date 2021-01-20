From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flask-appbuilder: 2.3.0 -> 3.1.1
Date: Wed, 20 Jan 2021 10:41:26 +0000
Message-ID: <109986.c763512457@nixpkgs.nixlore.dev>
In-Reply-To: <109986@nixpkgs.nixlore.dev>
References: <109986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109986#issuecomment-763512457
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We always test with nixpkgs-review against the current master to not miss any regressions since you created the PR. If virtualenv is broken on master than this needs a fix before we can build and fully review your PR.

I know. But it's good enough to check whether flask-appbuilder is actually working after the update.
Btw, virtualenv was fixed by reverting https://github.com/NixOS/nixpkgs/pull/109930.
