From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mesa: fix cross compilation to x86_64
Date: Thu, 09 Nov 2023 02:15:47 +0000
Message-ID: <233628.c1803056915@nixpkgs.nixlore.dev>
In-Reply-To: <233628@nixpkgs.nixlore.dev>
References: <233628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233628#issuecomment-1803056915
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The sphinx build failure on x86_64-linux seems to be intermittent / load-related. Let's try again:

I've been getting `sphinx` test failures on my machines too.  It's annoying.  I disabled the tests for that package.  This has happened before btw.

(and I don't think it is caused by this PR)

We should consider disabling the tests for the `sphinx` package.  It's just a documentation generator.
