From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm12: create fix-llvm-issue-49955.patch
Date: Thu, 06 Jan 2022 00:11:24 +0000
Message-ID: <152321.c1006177898@nixpkgs.nixlore.dev>
In-Reply-To: <152321@nixpkgs.nixlore.dev>
References: <152321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152321#issuecomment-1006177898
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I do not know.

Can you actually check if this is still an issue for LLVM 13 and HEAD and add the patch for these versions as well, if so? Otherwise we are just bound to run into this again at some point down the line (e. g. when we ship a GHC with LLVM 13 etc.).
