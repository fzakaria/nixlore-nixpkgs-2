From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildNpmPackage: init
Date: Mon, 05 Sep 2022 04:04:29 +0000
Message-ID: <189539.c1236520281@nixpkgs.nixlore.dev>
In-Reply-To: <189539@nixpkgs.nixlore.dev>
References: <189539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189539#issuecomment-1236520281
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A few small changes for today:
1. I've removed the package migration commits -- these will be made individually, after this is merged
2. The config hook no longer uses `$NIX_BUILD_TOP` when validating consistency between the lockfiles
3. Some general cleanup (removing useless comments and useless logging, moved the remaining local variables to be declared with `local`, and a wording change in an error message)
