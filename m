From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mathematica 12 does not start
Date: Sun, 18 Oct 2020 14:55:49 +0000
Message-ID: <100861.c711197993@nixpkgs.nixlore.dev>
In-Reply-To: <100861@nixpkgs.nixlore.dev>
References: <100861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100861#issuecomment-711197993
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does this help?
> 
> ```shell
> export USE_WOLFRAM_LD_LIBRARY_PATH=1
> export QT_XCB_GL_INTEGRATION=none
> mathematica
> ```

Indeed Mathematica starts as expected with these. In fact, it looks like `USE_WOLFRAM_LD_LIBRARY_PATH` alone is sufficient.
