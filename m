From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcj: fix compiler
Date: Wed, 05 Jul 2023 16:35:59 +0000
Message-ID: <236396.c1622111313@nixpkgs.nixlore.dev>
In-Reply-To: <236396@nixpkgs.nixlore.dev>
References: <236396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236396#issuecomment-1622111313
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe this PR is misunderstanding what `or` does.  It's not a boolean operator like e.g. `||`.  The `or` thing only provides default in case an attribute does not exist, but normally (i.e. with gcc-based compilers) all these `cc.lang*` attributes do exist and they're either `true` or `false`.

EDIT: this is just FYI.  I can't really spare time on java stuff.  I just noticed by accident.
