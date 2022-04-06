From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_*: don't force gcc8 on aarch64-linux
Date: Wed, 06 Apr 2022 12:45:02 +0000
Message-ID: <167517.c1090226621@nixpkgs.nixlore.dev>
In-Reply-To: <167517@nixpkgs.nixlore.dev>
References: <167517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167517#issuecomment-1090226621
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are there any plans on removing it before 22.05 or is that infeasible?

Maybe, there are a dozen or so packages that still depend on it. IIRC a few of them are non-trivial fixes. I'd be fine with just marking them all as broken and removing 1.16 but that'll likely annoy a few people.
