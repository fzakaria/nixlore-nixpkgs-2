From: "Dettorer" <Dettorer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Building `spice-gtk` fails because it cannot find Python's `pyparsing`
Date: Tue, 15 Feb 2022 19:44:58 +0000
Message-ID: <159270.c1040720892@nixpkgs.nixlore.dev>
In-Reply-To: <159270@nixpkgs.nixlore.dev>
References: <159270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/159270#issuecomment-1040720892
X-GitHub-Login: Dettorer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the issue is still persisting after 4 days :(

Not directly, it's fixed on master (and stable branches I guess, it builds on nixos-21.11 for example), but nixos-unstable can't catch up right now because of another completely unrelated issue, see #159612.
