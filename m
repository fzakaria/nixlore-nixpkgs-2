From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mkShellMinimal: Create an ultra minimal nix-shell
Date: Fri, 06 Aug 2021 12:20:14 +0000
Message-ID: <132617.c894221990@nixpkgs.nixlore.dev>
In-Reply-To: <132617@nixpkgs.nixlore.dev>
References: <132617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132617#issuecomment-894221990
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please don't use `/bin/sh`. It's only intended for programs that make calls to the C `system` function and such.

@roberth 

Do you have a source for this? I use `sh` when I don't need the extra power of `bash`
Or is that just the general position of nixos?

> I should really find how to do EditorConfig test locally :(

@fzakaria

From GH Actions: `echo "$PR_DIFF" | xargs editorconfig-checker -disable-indent-size`, I guess in your case you could adapt this to do a diff on your master or just run it on individual files you know you changed
