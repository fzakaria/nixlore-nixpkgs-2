From: "marius851000" <marius851000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] funkin: init at 0.4.1
Date: Tue, 13 Aug 2024 11:43:08 +0000
Message-ID: <163583.c2286041345@nixpkgs.nixlore.dev>
In-Reply-To: <163583@nixpkgs.nixlore.dev>
References: <163583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163583#issuecomment-2286041345
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does this package also include the game assets? I tried building to see for myself, but it currently does not evaluate. If yes we also need to mark it as unfree, [as the assets are not free](https://github.com/FunkinCrew/funkin.assets/blob/2e1594ee4c04c7148628bae471bdd061c9deb6b7/LICENSE.md)

What is the error? In any case, the assets should be properly integrated. (also, I checked, and aarch64 will not work without some development to the lime build tool. x86 should work if I add the necessary build flag thought)
