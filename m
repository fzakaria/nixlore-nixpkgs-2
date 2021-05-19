From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPythonPackage: add support for conda binary packages
Date: Wed, 19 May 2021 10:51:13 +0000
Message-ID: <123323.c843984853@nixpkgs.nixlore.dev>
In-Reply-To: <123323@nixpkgs.nixlore.dev>
References: <123323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123323#issuecomment-843984853
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The thing is, everything we add can be used and then you end up "supporting" it. The question is what we want to support!

This is a very good point I haven't yet thought about very much. It is probably better to first just bring the feature without a finished UI, then see which patterns evolve in the community and later when it's more clear how things are getting used, maybe add some more simplification to it.

Thanks, I haven't known about the `CODEOWNERS`. I will add myself there and also add some test for this.
