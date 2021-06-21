From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] citrix_workspace: add 21.04.0.11
Date: Mon, 21 Jun 2021 11:03:35 +0000
Message-ID: <127254.c864942522@nixpkgs.nixlore.dev>
In-Reply-To: <127254@nixpkgs.nixlore.dev>
References: <127254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127254#issuecomment-864942522
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> wfica -help still lists -icaroot (with one dash) as a supported option, but triggers the above error, when it gets executed during application launch. The command line (using pstree) looks like this:

Does `--icaroot` work?

Also, @adisbladis what did you do to test? Perhaps you did something slightly different and that's why you haven't found the issue :) 

If the approach suggested by @pmenke-de works fine, I think we should go with it for now & report the issue to Citrix.
