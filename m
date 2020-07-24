From: "adrian-gierakowski" <adrian-gierakowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] writers.makeScriptWriter: fix on Darwin\MacOS
Date: Fri, 24 Jul 2020 10:46:52 +0000
Message-ID: <93757.c663480245@nixpkgs.nixlore.dev>
In-Reply-To: <93757@nixpkgs.nixlore.dev>
References: <93757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93757#issuecomment-663480245
X-GitHub-Login: adrian-gierakowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

btw. for the tests to actually pass on darwin this fix is needed: https://github.com/NixOS/nixpkgs/pull/93585

and `writeHaskell` and `writeC` seem to be broken on darwin as well but I'm not sure how to address those
