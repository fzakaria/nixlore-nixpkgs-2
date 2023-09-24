From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] python3Packages.flitBuildHook: remove
Date: Sun, 24 Sep 2023 15:48:57 +0000
Message-ID: <254309.c1732601756@nixpkgs.nixlore.dev>
In-Reply-To: <254309@nixpkgs.nixlore.dev>
References: <254309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254309#issuecomment-1732601756
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Full disclosure, I just discovered #251880, a duplicate effort. I thought it was odd how every time i needed a patch, @tjni seemed to have just submitted one to the upstream. I tried searching for whether he had a nixpkgs pull, but for some reason it did not show up with my search terms. His work also targets additional issues such as darwin compat, while this PR stricly removes flitBuildHook only.
