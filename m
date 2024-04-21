From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: first output from multiple outputs isn't assigned to $out
Date: Sun, 21 Apr 2024 22:04:54 +0000
Message-ID: <190907.c2068216976@nixpkgs.nixlore.dev>
In-Reply-To: <190907@nixpkgs.nixlore.dev>
References: <190907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/190907#issuecomment-2068216976
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's fair to close this as "won't fix".

 - Multiple outputs are not a surprise (anymore).
 - implicitly aliasing the first output as `$out` isn't desirable AFAIK.

I don't see anything actionable here. If I'm wrong, feel free to open, and/or comment with what can be done here.
