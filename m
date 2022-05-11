From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wdomirror: fix build failure by applying patch from GH #5
Date: Wed, 11 May 2022 08:19:17 +0000
Message-ID: <172441.c1123336005@nixpkgs.nixlore.dev>
In-Reply-To: <172441@nixpkgs.nixlore.dev>
References: <172441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172441#issuecomment-1123336005
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah I know, I felt really guilty not using fetchpatch, but the guy who posted the patch posted it as (a) part of a github comment (not a PR) and (b) as part of a shell script with the patch as a here-doc inside the script which applies the patch.

I suppose I could have fetchurl'ed the github comment and then done some sed/awk/whatever to it but I think that would've been just as ugly.

So yeah, it's not pretty.  But the tool is very cute.
