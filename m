From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mercurial: 6.0.3 -> 6.1
Date: Fri, 04 Mar 2022 16:24:46 +0000
Message-ID: <162388.c1059312662@nixpkgs.nixlore.dev>
In-Reply-To: <162388@nixpkgs.nixlore.dev>
References: <162388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162388#issuecomment-1059312662
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`tortoisehg` fails to start with an error pop-up saying that it's not
compatible with `mercurial` 6.1, making the smoke test fail as expected.

We need to wait for a new `tortoisehg` release, which should arrive soon-ish.

Upstream issue: https://foss.heptapod.net/mercurial/tortoisehg/thg/-/issues/5771
