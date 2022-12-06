From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python env: pip behaves as if in a virtualenv when it isn't
Date: Tue, 06 Dec 2022 12:26:23 +0000
Message-ID: <201037.c1339248314@nixpkgs.nixlore.dev>
In-Reply-To: <201037@nixpkgs.nixlore.dev>
References: <201037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201037#issuecomment-1339248314
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I believe altering line 38 to
> 
> ```
>         sys.prefix = sys.exec_prefix = sys.base_prefix = prefix
> ```
> 
> ...should be enough to resolve the problem.

This is worth giving a shot but I can imagine this to cause trouble as well.
