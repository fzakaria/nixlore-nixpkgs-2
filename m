From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: aarch64-linux: gcc9 -> gcc12
Date: Sun, 12 Feb 2023 09:13:16 +0000
Message-ID: <207135.c1426981528@nixpkgs.nixlore.dev>
In-Reply-To: <207135@nixpkgs.nixlore.dev>
References: <207135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207135#issuecomment-1426981528
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lovesegfault: so, let me ask explicitly for the upload.

Target paths are a bit trickier than usual.  Customarily we use name of the commit from which the new tools were generated and which was already merged at that point.  Here we need to switch the gcc version first to build the bootstrap tools, but that commit isn't well usable until the new tools get used.  (That's why aarch64-linux has been stuck on old gcc in the first place.)  Still, I think we can include such a commit in history; in particular I'll suggest this commit and upload path: https://github.com/vcunat/nixpkgs/commit/7c026bae62d29600b42359b370b620602e8c498e
