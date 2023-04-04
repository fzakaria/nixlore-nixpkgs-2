From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setup-hooks/strip.sh: preserve file dates
Date: Tue, 04 Apr 2023 16:59:43 +0000
Message-ID: <224669.c1496307746@nixpkgs.nixlore.dev>
In-Reply-To: <224669@nixpkgs.nixlore.dev>
References: <224669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224669#issuecomment-1496307746
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think we should do this in addition to the other PR that fixes the same issue to be on the safe side.

I agree: even though for *that* package on non-Windows platforms removing the files is probably the better option, we don't want to leak build timestamps into the stripped files for any other packages either
