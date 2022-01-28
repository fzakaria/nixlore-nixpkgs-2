From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] treewide: remove some libglade dependents
Date: Fri, 28 Jan 2022 16:21:51 +0000
Message-ID: <155061.c1024376034@nixpkgs.nixlore.dev>
In-Reply-To: <155061@nixpkgs.nixlore.dev>
References: <155061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155061#issuecomment-1024376034
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I could build this by removing the following files from https://github.com/NixOS/nixpkgs/pull/155061.patch

```
pkgs/applications/misc/tomboy/default.nix
pkgs/applications/editors/monodevelop/git-revert-12d610fb3f6dce121df538e36f21d8c2eeb0a6e3.patch
```
There is some issue in applying the patch file on the latest master branch. The two files I pointed are the reason for the issues.
