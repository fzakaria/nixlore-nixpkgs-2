From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: Convert contributing/* to markdown
Date: Fri, 23 Apr 2021 07:37:28 +0000
Message-ID: <120298.c825459912@nixpkgs.nixlore.dev>
In-Reply-To: <120298@nixpkgs.nixlore.dev>
References: <120298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120298#issuecomment-825459912
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also started dabbling at it a few days ago, and wondered how we can efficiently check for equivalency of the conversion. Just `diff`ing the resulting HTML is impractical, because potentially different formatting will produce a lot of noise, and the document is huge. It sure did on the `xml` intermediates. @bobby285271 did you try anything like that?

Side note: I could not build the `master` docs on macOS 10.14, because `/doc/doc-support/default.nix` does not properly build, which is weird: The build *succeeds*, but its `result` symlink goes nowhere, the target file in `/nix/store/` does not come into existence. It works on `release-20.09` though. Bisecting it was just too much for me to get going with the docs. Maybe someone has a hunch what's going on?
