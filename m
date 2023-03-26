From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] RFC: Migrate all Rust packages to `importCargoLock`
Date: Sun, 26 Mar 2023 12:24:23 +0000
Message-ID: <217084.c1484081091@nixpkgs.nixlore.dev>
In-Reply-To: <217084@nixpkgs.nixlore.dev>
References: <217084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217084#issuecomment-1484081091
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Since this PR will cause a lot of `Cargo.lock` files to be put in the tree, it would be appropriate, to add a line to https://github.com/NixOS/nixpkgs/blob/master/.gitattributes like this:~~
```
**/Cargo.lock linguist-generated
```
~~This tells GitHub not to render those files in diffs to begin with.~~
EDIT:
It seems like GitHub already does recognize that filename and that change is not needed after all.
