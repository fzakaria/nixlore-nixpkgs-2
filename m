From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sudo: 1.9.7p2 -> 1.9.8p2
Date: Wed, 22 Dec 2021 12:19:23 +0000
Message-ID: <151257.c999535393@nixpkgs.nixlore.dev>
In-Reply-To: <151257@nixpkgs.nixlore.dev>
References: <151257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151257#issuecomment-999535393
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Breaks ARMv8 build. See https://github.com/NixOS/nixpkgs/pull/138007#issuecomment-920008600 for some previous work related to 1.9.8 update.

I haven't managed to reproduce the nixos test flakiness I previously experienced with 1.9.8 (pre-p1) so it might have been fixed in p1 or p2. I think that if the ARMv8 change gets picked from my previous attempt (#137714) this should be good to go.
