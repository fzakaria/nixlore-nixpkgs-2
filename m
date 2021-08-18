From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cmake/setup-hook.sh: Don't skip build-RPATH
Date: Wed, 18 Aug 2021 00:15:38 +0000
Message-ID: <108496.c900715458@nixpkgs.nixlore.dev>
In-Reply-To: <108496@nixpkgs.nixlore.dev>
References: <108496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108496#issuecomment-900715458
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@smancill Agree w.r.t. separate commits and the staging merge, but I assume @knedlsepp was planning to do that cleanup before the PR is merged.

I am not sure why you are bringing up the install RPATH here as this PR only affects the build RPATH.

> It should be left to the maintainers to remove

Why? If the behavior is unchanged and we're just removing these now-redundant statements, that seems like due diligence to me, in line with other treewide cleanups.
