From: "Tom-Hubrecht" <Tom-Hubrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Allow changing the patch command
Date: Sat, 26 Aug 2023 18:24:26 +0000
Message-ID: <251622.c1694438195@nixpkgs.nixlore.dev>
In-Reply-To: <251622@nixpkgs.nixlore.dev>
References: <251622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251622#issuecomment-1694438195
X-GitHub-Login: Tom-Hubrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If this was the case a lot of patches in the tree would not apply. Can you provide a source for this?

Sure, the PR that made me realize this was https://github.com/NixOS/nixpkgs/pull/250565 , when trying to apply https://github.com/NixOS/nixpkgs/pull/250565.patch , the file `gatherer-Cargo.lock` would not be created.
