From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ardour: 6.9 -> 7.1
Date: Sun, 16 Oct 2022 19:35:10 +0000
Message-ID: <196290.r1143330521@nixpkgs.nixlore.dev>
In-Reply-To: <196290@nixpkgs.nixlore.dev>
References: <196290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196290#pullrequestreview-1143330521
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I didn't know about the release until I saw the notification for this PR.
Thanks for the happy surprise, works a charm!

I would like to keep 6.9 available for a while, both since 7.0 is less well tested (I already had a crash) and because 7.0 introduces a new file format.

Could you add an entry in ``all-packages.nix`` for both ``ardour6`` and ``ardour7``, and point ``ardour``  to ``ardour7``?
