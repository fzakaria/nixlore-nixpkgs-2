From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradle: 7.3.2 -> 7.3.3, 6.9.1 -> 6.9.2, pdftk: 3.3.1 -> 3.3.2
Date: Wed, 22 Dec 2021 20:39:27 +0000
Message-ID: <151790.c999867313@nixpkgs.nixlore.dev>
In-Reply-To: <151790@nixpkgs.nixlore.dev>
References: <151790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151790#issuecomment-999867313
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, these fixed output derivations are annoying me...

Updating output hashes fixed:
 - `pdftk` (and transitively `diffoscope`, `gscan2pdf`, `pdfchain`)
 - `jadx` (and transitively `apkleaks`)
 - `scenebuilder`

I still don't understand why `mucommander` is failing. @volth since you are the maintainer for `mucommander`, maybe you can help out?
