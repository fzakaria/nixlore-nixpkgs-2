From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: separateDebugInfo causes impurity (ca-derivations)
Date: Tue, 21 Dec 2021 07:26:03 +0000
Message-ID: <151475.c998536005@nixpkgs.nixlore.dev>
In-Reply-To: <151475@nixpkgs.nixlore.dev>
References: <151475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151475#issuecomment-998536005
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The build ID is for associating debug files with their active binaries. They are deterministically generated from the binaries themselves. So while it may look like a "root cause", i think you've got the causality reversed -- this is a symptom, and not a cause. As long as any variation exists in the binaries, the build ID will differ. Once the binaries are concretely reproducible, the build ID will become reproducible too. 

https://www.mail-archive.com/reproducible-builds@alioth-lists.debian.net/msg00734.html
