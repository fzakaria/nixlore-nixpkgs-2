From: "2gn" <2gn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sshed: init at 1.2.0
Date: Thu, 06 Apr 2023 04:33:10 +0000
Message-ID: <224942.c1498479427@nixpkgs.nixlore.dev>
In-Reply-To: <224942@nixpkgs.nixlore.dev>
References: <224942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224942#issuecomment-1498479427
X-GitHub-Login: 2gn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

resolves #224735

I'm trying to figure out how to rename the outputted binary from `cmd` to `sshed`, thus this PR is in draft phase.
Helps are welcomed.

edit: after some attempts, I ended up adding pre-installation fixup to rename the binary. Not sure if it's the cleanest way to do this though, it works.
