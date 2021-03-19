From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vsce/MS-vsliveshare.vsliveshare: 1.0.3912 -> 1.0.3968
Date: Fri, 19 Mar 2021 12:29:35 +0000
Message-ID: <116820.r616347677@nixpkgs.nixlore.dev>
In-Reply-To: <116820@nixpkgs.nixlore.dev>
References: <116820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116820#pullrequestreview-616347677
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested login + connected to a shared session using 2 instances using a local build:
```bash
$ cd /path/to/nixpkgs_on_deviant_branch
$ nix-build -I nixpkgs=. -E 'with import <nixpkgs> {config={allowUnfree = true;};}; vscode-with-extensions.override {vscodeExtensions = with vscode-extensions; [ms-vsliveshare.vsliveshare];}'
# ..
```
Still works fine.

Reviewed-by: jraygauthier <jraygauthier@users.noreply.github.com>
