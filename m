From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jetbrains: Fix update.pl script for MPS and update
Date: Fri, 30 Jul 2021 10:13:49 +0000
Message-ID: <132043.c889791430@nixpkgs.nixlore.dev>
In-Reply-To: <132043@nixpkgs.nixlore.dev>
References: <132043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132043#issuecomment-889791430
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like they have changed the packaging, all the newer versions fail for some reason, such as:
```
patchelf: getting info about 'bin/fsnotifier64': No such file or directory
```
I'll look into this...
