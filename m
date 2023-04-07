From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snobol4: init at 2.3.1
Date: Fri, 07 Apr 2023 09:14:32 +0000
Message-ID: <225028.c1500104698@nixpkgs.nixlore.dev>
In-Reply-To: <225028@nixpkgs.nixlore.dev>
References: <225028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225028#issuecomment-1500104698
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > 3 packages failed to build:
> 
> Any decipherable errors? I suppose I should have been stricter with the sandbox. The Makefile tries too hard to find things in `/usr` sometimes.

It seems like I pushed the wrong commit, there was a replacement missing. I have also replaced `substituteInPlace`  with a patch.
