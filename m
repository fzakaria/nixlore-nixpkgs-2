From: "aikrahguzar" <aikrahguzar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sageWithDoc: fix documentation index
Date: Mon, 05 Sep 2022 13:21:14 +0000
Message-ID: <189776.c1237019088@nixpkgs.nixlore.dev>
In-Reply-To: <189776@nixpkgs.nixlore.dev>
References: <189776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189776#issuecomment-1237019088
X-GitHub-Login: aikrahguzar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @aikrahguzar If you don't mind waiting for a while as Sage gets built (on your machine) by Nix, you can run `nix-build -I nixpkgs=https://github.com/collares/nixpkgs/archive/382129c3a83f7e58b9fa57c18f516b471bbf6826.tar.gz -E 'with (import <nixpkgs> {}); sage.doc'`. This will print a path as the very last line, as well as create a `result` symlink in your current directory. Both of these should point to the new docs.

I tried this and I can confirm that I get a full index now. Thanks a lot!
Edit: This does solve the issue of generating a docset too, so thanks again!
