From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] busybox: 1.32.0 -> 1.32.1
Date: Sun, 10 Jan 2021 01:26:16 +0000
Message-ID: <108708.c757396103@nixpkgs.nixlore.dev>
In-Reply-To: <108708@nixpkgs.nixlore.dev>
References: <108708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108708#issuecomment-757396103
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> while I agree it's better to split `name` into `pname` and `version`, I have to admit it's somewhat frustrating to see a bugfix being delayed by comments not directly related to the changes in the PR (that problem was already present on master). IMHO it would have been better to propose that improvement as a separate PR.

If I got hold of someone we can also fix this. Not like it is delaying it by weeks.

A discussions about RFCs delays it far more.

> Also not in favor of adding that to every new PR.

pname and version is required for a new packages and old one should adapt it.

> It doesn't seem like there's consensus on it anyways (I think I saw an RFC that was closed / denied) so I don't know what we want to do going forward.

We don't have unstable here but I am going to explain it anyway. If there are two versions of a package the unstable of the unstable package goes into pname. If you track a git branch it goes to the version.

Also it does not matter if it gets changed later or not because it is going to be a treewide change and then it does not matter if 300 or 350 package get changed.


Also it took two days to get this merged so please do not complain about delaying something.
