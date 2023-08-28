From: "Itaros" <Itaros@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lldb 16.0.6 broken
Date: Mon, 28 Aug 2023 13:46:18 +0000
Message-ID: <244609.c1695731260@nixpkgs.nixlore.dev>
In-Reply-To: <244609@nixpkgs.nixlore.dev>
References: <244609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244609#issuecomment-1695731260
X-GitHub-Login: Itaros
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did git bisect(that took a while). The commit in question which broke it is 251c55700d3ef977506c3f664888780f707f4a55
There is some new weird machinery which fell under the bus and runtime deps are lost in transit.
