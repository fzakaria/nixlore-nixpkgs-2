From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nlohmann_json: 3.9.1 -> 3.10.2 and make checkPhase work
Date: Sat, 11 Sep 2021 13:36:24 +0000
Message-ID: <137019.c917408927@nixpkgs.nixlore.dev>
In-Reply-To: <137019@nixpkgs.nixlore.dev>
References: <137019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137019#issuecomment-917408927
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * Run the tests with `ctest -LE git_required`

`-LE not_reproducible|git_required` seems good as well and is recommended by upstream (unless something changed since 3.10.0?)
