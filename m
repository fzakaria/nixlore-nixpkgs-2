From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nanomsg: fix pkgconfig file
Date: Fri, 12 Aug 2022 17:37:11 +0000
Message-ID: <181813.c1213356638@nixpkgs.nixlore.dev>
In-Reply-To: <181813@nixpkgs.nixlore.dev>
References: <181813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181813#issuecomment-1213356638
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it would be good if you use `fetchpatch` to download https://github.com/nanomsg/nanomsg/commit/e3323f19579529d272cb1d55bd6b653c4f34c064.patch (with a comment pointing to the PR) instead of manually including the patch, so we can get this merged.
