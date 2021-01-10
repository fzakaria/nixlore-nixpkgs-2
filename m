From: "brano543" <brano543@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Openssl mingw fix
Date: Sun, 10 Jan 2021 20:20:04 +0000
Message-ID: <108170.c757537484@nixpkgs.nixlore.dev>
In-Reply-To: <108170@nixpkgs.nixlore.dev>
References: <108170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108170#issuecomment-757537484
X-GitHub-Login: brano543
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > > I am unable to reproduce the issue you are having. I have tested my changes against latest nixpkgs-unstable branch.
> > > 
> > > 
> > > You have the patch locally but we do not so we can't fetch it.
> > 
> > 
> > I am confused a little. I wanted to contribute to solving #82924 for Windows. The only change I did was to openssl default.nix file. I didn't add any other files locally.
> > What do I need to do then so you guys can merge the fix?
> 
> I wasn't able to build this, because the cross-gcc to mingw referred to a non-existent patch file (https://raw.githubusercontent.com/lhmouse/MINGW-packages/740f233da00c4fb5bcc225b2e29768824bcecc58/mingw-w64-gcc-git/9000-gcc-10-branch-Added-mcf-thread-model-support-from-mcfgthread.patch), which seems to have disappeared from the internet.
> 
> This has been solved in the meantime, by inlining the patches (see #107978).
> 
> Please rebase this PR to master, and as requested by @peti, don't reformat unrelated things.

I have cleaned up the commit and resolved the merge conflict with commit https://github.com/NixOS/nixpkgs/commit/f52263ced0937e72453e7fbce9fefb5f425f650b
