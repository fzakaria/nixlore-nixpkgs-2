From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] draft: per-dso .so resolution cache on glibc
Date: Thu, 29 Dec 2022 23:48:02 +0000
Message-ID: <207893.c1367640908@nixpkgs.nixlore.dev>
In-Reply-To: <207893@nixpkgs.nixlore.dev>
References: <207893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207893#issuecomment-1367640908
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ran nixpkgs-review on the branch until nix got oomkilled. after 30k of 80k packages built and only 117 failures (most of which were dead links, broken FOD hashes, or requireFile instances) it looks like no errors are going to show up there.
