From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg.libX11: 1.7.0 -> 1.7.1
Date: Fri, 25 Jun 2021 07:00:38 +0000
Message-ID: <123622.c868272429@nixpkgs.nixlore.dev>
In-Reply-To: <123622@nixpkgs.nixlore.dev>
References: <123622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123622#issuecomment-868272429
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hehe, tricked OfBorg by merging too fast.
> 
> I'm keeping the backporting label, as 21.05 currently has no branch. @jonringer: perhaps we'd better create `staging-21.05` branch already? I could even add a jobset, but I mainly wanted to just use git instead of using labels to defer the work for later.

yea, we can create another staging-21.05. I wanted to have hydra in a better state than the 200k builds queued  that we had around a week ago.
