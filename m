From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pidgin: put packages in a different scope
Date: Sat, 15 Jul 2023 23:23:13 +0000
Message-ID: <243679.r1531639013@nixpkgs.nixlore.dev>
In-Reply-To: <243679@nixpkgs.nixlore.dev>
References: <243679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243679#pullrequestreview-1531639013
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

python, perl, and lua which have withPackages call the function with their own package sets
`lua.withPackages(ps: with ps; [ busted luafilesystem ])`

after this we can merge i think
