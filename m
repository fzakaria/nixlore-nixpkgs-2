From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.{hedgehog-classes, hgeometry, hgeometry-combinatorial}: unbreak
Date: Sun, 21 Mar 2021 18:15:12 +0000
Message-ID: <116931.c803635131@nixpkgs.nixlore.dev>
In-Reply-To: <116931@nixpkgs.nixlore.dev>
References: <116931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116931#issuecomment-803635131
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cdepillabout Upstream indicates that with our setup, the doctests for `hgeometry-combinatorial` wouldn't work. Seems like they are having trouble linking against the cbits of the base package: <https://github.com/noinia/hgeometry/issues/132#issuecomment-803605812>

You know more about doctests than me, any chance we can make them work?
