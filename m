From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/python: use python3Packages instead of python3.pkgs
Date: Sat, 23 Sep 2023 09:02:08 +0000
Message-ID: <256816.c1732259901@nixpkgs.nixlore.dev>
In-Reply-To: <256816@nixpkgs.nixlore.dev>
References: <256816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256816#issuecomment-1732259901
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In my opinion we should have `withPackages` and `buildEnv` available first in the packages set. Then we can change all occurrences. Having some in one form, others in another will be confusing.

Moving those is a separate issue to the usage of python3.pkgs

There are packages currently being added that use python3.pkgs because of the documentation 

python3Packages.withPackages does not make sense
