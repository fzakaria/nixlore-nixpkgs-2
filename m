From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310: fix build on darwin
Date: Sat, 01 May 2021 19:01:55 +0000
Message-ID: <119921.r649810129@nixpkgs.nixlore.dev>
In-Reply-To: <119921@nixpkgs.nixlore.dev>
References: <119921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119921#pullrequestreview-649810129
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> Thanks! Maybe it’d be more future‐proof to use `pythonAtLeast "3.7"`

Yeah, I think this is reasonable. That way it becomes a more obvious build failure if these don't apply.

> unless there’s any realistic expectation of these patches becoming unnecessary in a near‐future release?

I don't think so. I just bumped [the issue](https://bugs.python.org/issue34027) in an attempt to get it moving again though.
