From: "jdelStrother" <jdelStrother@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] manticoresearch: init at 5.0.3
Date: Fri, 21 Oct 2022 10:50:51 +0000
Message-ID: <186112.c1286790076@nixpkgs.nixlore.dev>
In-Reply-To: <186112@nixpkgs.nixlore.dev>
References: <186112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186112#issuecomment-1286790076
X-GitHub-Login: jdelStrother
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > https://github.com/manticoresoftware/re2
> 
> Strange that they're using a really old version of re2. Hopefully the latest version of re2 might work as well

Yeah. It seems like they default to using a preinstalled version of re2 if they find it, though (https://github.com/manticoresoftware/manticoresearch/blob/c63d173592388ebaf8f17478c4930a3fce903c0f/cmake/GetRE2.cmake#L35-L36), so I'm assuming they're not that picky about the exact version.
