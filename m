From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qbittorrent doesn't see python
Date: Thu, 10 Dec 2020 20:33:53 +0000
Message-ID: <104221.c742781702@nixpkgs.nixlore.dev>
In-Reply-To: <104221@nixpkgs.nixlore.dev>
References: <104221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104221#issuecomment-742781702
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I felt some straw making there, but there is no escaping that in a dialog.

To be fair, in the mentioned PR person initially was doing `sed` patching of the upstream code. So at least I directed the person to the proper solution.
I arrived into Nixpkgs when such thing was not around, or not widespread, as I always knew - runtime deps were not covered, it was an answer back in a day, and never known about usage of path expansion in the derivation, nor during reading and contributing code ever draw my attention to `--prefix PATH ${makeBinPath [ python ]}";`, nor it ever was explained to me. Thou I probably not very active in Nixpkgs in last 2 years.
Nix system is vast, and was too frequently changing when I learned it, so I in some parts gave up until it settles more, after that I am in the lazy mode, and honestly, due to vastness of the practices - there should be no preliminary expectations, at least until information forms into parsable/cross-referencing Wiki. Even years ago people pointed one-another to the docs all the time, nothing changed from that time, except docs got bigger and more nuanced and there are more people, and the problem of punning everything in the sequential manual stayed.

In other words - I am thankful that my old knowledge was confronted and the current practice was explained, though simply pointing to the solution in the right place would've been at least more effective.

So I am interested that this solution exists, fair enough, path expansion seems like a solution.
