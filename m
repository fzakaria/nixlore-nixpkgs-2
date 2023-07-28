From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xfsprogs: removed unneeded make configure invocation and build inputs
Date: Fri, 28 Jul 2023 14:24:32 +0000
Message-ID: <233765.c1655781496@nixpkgs.nixlore.dev>
In-Reply-To: <233765@nixpkgs.nixlore.dev>
References: <233765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233765#issuecomment-1655781496
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`git` suggests you are not using `xfsprogs` derivation as is. Could it be you are using `git` checkout of `xfsprogs` and need a few extra depends to generate build system files that are normally present in release tarball?
