From: "marius851000" <marius851000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] funkin: init at 0.4.1
Date: Sun, 11 Aug 2024 17:02:30 +0000
Message-ID: <163583.c2282825567@nixpkgs.nixlore.dev>
In-Reply-To: <163583@nixpkgs.nixlore.dev>
References: <163583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163583#issuecomment-2282825567
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So there is a look file for dependancy with revision. While it’s probably a good news for a flake (it should be able to parse the json and fetch the exact locked version of the deps. As long as it has either an hash or a git revision id), it isn’t that much for NixPkgs, as import for derivation (which would allow such things in NixPkgs) is currently prohibited in here due to what I think I remember is concern about C.I. not being able to separate evaluation phase with build phase.
