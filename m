From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: makeBinaryWrapper: Variable expansion at runtime
Date: Wed, 11 May 2022 21:21:58 +0000
Message-ID: <172583.c1124306926@nixpkgs.nixlore.dev>
In-Reply-To: <172583@nixpkgs.nixlore.dev>
References: <172583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172583#issuecomment-1124306926
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure we're talking about the same thing. Command substitution is the `$(...)` syntax, e.g. `--add-flags '--path $(foo)/bar'`.

Ah ok.

I wasn't thinking of actually covering this case at all with `wordexp`, because this would basically involve a subprocess and I am almost sure that `wordexp` wouldn't cover those cases (if this does I am impressed... and I also kinda of fear how this library actually works).

This would be probably the 5% that I said before that still needs `makeWrapper`.
