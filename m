From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic.lz4: fix build
Date: Tue, 04 Oct 2022 22:45:27 +0000
Message-ID: <194171.c1267684391@nixpkgs.nixlore.dev>
In-Reply-To: <194171@nixpkgs.nixlore.dev>
References: <194171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194171#issuecomment-1267684391
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same as #191915. Dropped the conditional applying of the patch while merging master into staging-next just now. This way we notice faster when it doesn't apply anymore and it doesn't break the shared library build.
