From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpython: have powerpc64le use "ppc64le" to follow PEP600
Date: Sun, 10 Apr 2022 09:34:32 +0000
Message-ID: <168083.c1094229449@nixpkgs.nixlore.dev>
In-Reply-To: <168083@nixpkgs.nixlore.dev>
References: <168083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168083#issuecomment-1094229449
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I can look into creating this patch myself (and will be sure to test it on aarch64 if you create it), but it should be easy for you to check if simply patching `self.manylinux` to `False` [here](https://riverbankcomputing.com/hg/sip/file/tip/sipbuild/project.py#l342) fixes the build.
> 
> I'm testing this now, but the build will need to run overnight. If this works, I'm perfectly happy with it being merged instead of my PR.

It looks like this worked!  I've written it up as #168115; if you'd prefer that one instead it's all the same to me.  #168115 is marked as draft right now because I need to do one last rebuild with it to make sure nothing broke; assuming it doesn't I'll un-draft it in the morning.
