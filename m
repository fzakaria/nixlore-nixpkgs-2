From: "lhmouse" <lhmouse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mingw cross-compiler is broken when invoked outside of nix
Date: Mon, 27 May 2024 01:47:47 +0000
Message-ID: <144126.c2132504667@nixpkgs.nixlore.dev>
In-Reply-To: <144126@nixpkgs.nixlore.dev>
References: <144126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144126#issuecomment-2132504667
X-GitHub-Login: lhmouse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@W1M0R 
> There is also this, but I'm not sure what to make of it: https://www.scitepress.org/Papers/2021/102379/102379.pdf

I have been aware of it. The article is outdated. Since the 2022 refactor, binary files are distributed as GitHub Releases and are not committed to the repo.

A threading library may be required even when there appears to be no multithreading stuff. For example, initialization of local `static` objects with a constructor has to be thread-safe.
