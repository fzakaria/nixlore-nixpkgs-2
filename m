From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: makeBinaryWrapper: Variable expansion at runtime
Date: Wed, 11 May 2022 19:37:24 +0000
Message-ID: <172583.c1124215132@nixpkgs.nixlore.dev>
In-Reply-To: <172583@nixpkgs.nixlore.dev>
References: <172583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172583#issuecomment-1124215132
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Executing the wrapper will have the side effect of executing the program it wraps though. How would we know if the wrapper crashes or the program itself does? A solution to this might be to replace EXECUTABLE with a dummy shell script and rebuild/run in the post build phase.

Yeah, I think substituting the wrapper with a dummy should be doable during testing.

However, we can also ignore this issue for now. I mean, most people should run the binary at least once.

The main issue would be during mass migrations though.
