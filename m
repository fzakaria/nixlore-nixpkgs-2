From: "nicknovitski" <nicknovitski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] taskwarrior: 2.5.2 -> 2.5.3
Date: Wed, 17 Feb 2021 22:04:09 +0000
Message-ID: <113056.c780884713@nixpkgs.nixlore.dev>
In-Reply-To: <113056@nixpkgs.nixlore.dev>
References: <113056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113056#issuecomment-780884713
X-GitHub-Login: nicknovitski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Also the test fails because the program behind `/usr/bin/env` in run_all script is not available.
> 
> That is still not fixed.

Yeah, there's actually a bunch of files in the test folder with usr/bin/env shebangs and were only working because I'm not using sandboxes yet.  I'll re-request review when I think I have it fixed.
