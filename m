From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hadolint: patch to permit our language-docker version
Date: Fri, 05 Nov 2021 10:56:43 +0000
Message-ID: <144725.c961799029@nixpkgs.nixlore.dev>
In-Reply-To: <144725@nixpkgs.nixlore.dev>
References: <144725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144725#issuecomment-961799029
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sure, I can put it on a fork. The original commit itself touches some more files which don't cleanly apply however.


You can use `includes`/`excludes` to filter the patch in `fetchpatch`.
