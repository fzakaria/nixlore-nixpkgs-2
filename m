From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] upgrade msbuild and fix omnisharp-roslyn
Date: Fri, 06 Aug 2021 19:02:08 +0000
Message-ID: <132165.c894459460@nixpkgs.nixlore.dev>
In-Reply-To: <132165@nixpkgs.nixlore.dev>
References: <132165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132165#issuecomment-894459460
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought about adding myself as maintainer.  I'm still working on some cleanup of the nuget dependencies.  I'd love it if all of that was dealt with in a consistent manner across nixpkgs, but `msbuild` has so many quirks around bootstrapping that it's quite a pain in the ass.  I'd like to at least make `create-deps.sh` easier to use.
