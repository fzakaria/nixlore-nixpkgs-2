From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_testing: 6.5-rc7 -> 6.6-rc1
Date: Mon, 11 Sep 2023 16:11:30 +0000
Message-ID: <254551.c1714190349@nixpkgs.nixlore.dev>
In-Reply-To: <254551@nixpkgs.nixlore.dev>
References: <254551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254551#issuecomment-1714190349
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Removal of `$out/lib/modules/${modDirVersion}/source` from `KBuild`. Currently just ignoring the failing `unlink` call.

Seems like the right thing to do.
