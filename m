From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.setuptools-scm: fix in python 3.7
Date: Mon, 31 Oct 2022 07:55:03 +0000
Message-ID: <198753.c1296723053@nixpkgs.nixlore.dev>
In-Reply-To: <198753@nixpkgs.nixlore.dev>
References: <198753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198753#issuecomment-1296723053
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm going to close this, because it doesn't solve my actual problem. While this fixes the build of setuptools_scm in Python 3.7, it seems to cripple it. Brainstorming is needed on how to resolve this. It's related to https://github.com/pypa/packaging-problems/issues/342.
