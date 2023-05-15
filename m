From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bintools-wrapper: support `lld`'s `-flavor` argument
Date: Mon, 15 May 2023 08:34:03 +0000
Message-ID: <231960.c1547423322@nixpkgs.nixlore.dev>
In-Reply-To: <231960@nixpkgs.nixlore.dev>
References: <231960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231960#issuecomment-1547423322
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It makes sense to me — it completely changes how argument parsing works.

I mean then it isn't really a flag, is it?  It sounds like this flavor business is really part of `argv[0]`.  Or should be.  Can't you folks just make four different `lld-${flavor}` wrappers for the four approved flavors?
