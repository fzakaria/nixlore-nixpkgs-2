From: "pwetzel" <pwetzel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mwprocapture: fix compile on new GCC and new linux kernel
Date: Mon, 16 Jan 2023 16:04:22 +0000
Message-ID: <176013.c1384255176@nixpkgs.nixlore.dev>
In-Reply-To: <176013@nixpkgs.nixlore.dev>
References: <176013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176013#issuecomment-1384255176
X-GitHub-Login: pwetzel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this made sense, but given Magewell's lack of updates maybe it's just better left alone? Driver is still good on three out of five LTS kernels. Chasing every kernel release could be a bit of work and we can't even get a maintainer to notice the issue here.
