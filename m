From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpython: have powerpc64le use "ppc64le" to follow PEP600
Date: Sun, 10 Apr 2022 02:10:50 +0000
Message-ID: <168083.c1094159882@nixpkgs.nixlore.dev>
In-Reply-To: <168083@nixpkgs.nixlore.dev>
References: <168083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168083#issuecomment-1094159882
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm still not confident that Python itself expects to be called `ppc64` and that having `ppc64` in the wheel name isn't just an unfortunate mistake which should be adapted for elsewhere. Can you double check with upstream for guidance?

Like I said in the previous issue, I think the right solution might be to just not build manylinux wheels by default.
