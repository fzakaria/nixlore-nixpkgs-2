From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc/common: add disableGdbPlugin option
Date: Tue, 21 Feb 2023 17:51:35 +0000
Message-ID: <216237.r1307907710@nixpkgs.nixlore.dev>
In-Reply-To: <216237@nixpkgs.nixlore.dev>
References: <216237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216237#pullrequestreview-1307907710
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Apart from one flag inversion the change looks good.

Can you add a 1-sentence `Why` motivation description as well? A few reasons I could make up are:
- cut down on build times (does it save a lot?)
- does the default value cause some other problems during bootstrap? (which? extra depends? something probes it? some c++-specific failures?)
- just a handy switch to flip to debug some gcc aspect?
- something else?

Reviewed-by: trofi <trofi@users.noreply.github.com>
