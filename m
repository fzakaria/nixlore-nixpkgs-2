From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next: 21.11 iteration 9 - 2022-04-07
Date: Sat, 09 Apr 2022 14:34:05 +0000
Message-ID: <167647.c1094045255@nixpkgs.nixlore.dev>
In-Reply-To: <167647@nixpkgs.nixlore.dev>
References: <167647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167647#issuecomment-1094045255
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've backported a few fixes for the things that looked important. Most of the things are either a) flaky (usually timing related things) b) darwin sandbox related (like wanting to access `/tmp`), I don't have enough in me to work through those, sorry.
