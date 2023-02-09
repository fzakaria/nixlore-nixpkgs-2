From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc: add a simpler explanation of dependencies
Date: Thu, 09 Feb 2023 18:39:35 +0000
Message-ID: <213403.c1424651641@nixpkgs.nixlore.dev>
In-Reply-To: <213403@nixpkgs.nixlore.dev>
References: <213403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213403#issuecomment-1424651641
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OOC what's the guidance on python packages as test dependencies? They are libraries, but aren't linked against test executables. They're not referenced through `PATH` but they are referenced through `PYTHONPATH`, which feels similar in spirit. Do they belong in `nativeCheckInputs` or `checkInputs`?
