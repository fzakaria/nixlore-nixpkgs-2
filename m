From: "lukego" <lukego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Common lisp update
Date: Wed, 20 Oct 2021 14:04:40 +0000
Message-ID: <142209.c947700768@nixpkgs.nixlore.dev>
In-Reply-To: <142209@nixpkgs.nixlore.dev>
References: <142209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142209#issuecomment-947700768
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So, caveman is still broken in an unclear way with 2.1.9?

The specific error that I get on caveman is obscure but seems consistent with a package not being supported: https://gist.github.com/lukego/08efa6f9d2683d07187d3b95c9b94d7d.

I am not familiar with Caveman. On the one hand Quicklisp seems to list it as supported. On the other hand its [Github repo](https://github.com/fukamachi/caveman) seems to have been replaced with Caveman2 which Quicklisp treats as a separate package. So I don't know what to think about that and am inclined to drop it unless someone specifically needs it.

> I am now considering squash-merging

That would suit me fine. If you need any git-fu work from me though just let me know.
