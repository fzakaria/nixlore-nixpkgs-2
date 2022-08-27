From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphviz: 5.0.0 -> 5.0.1
Date: Sat, 27 Aug 2022 11:00:32 +0000
Message-ID: <188175.c1229171266@nixpkgs.nixlore.dev>
In-Reply-To: <188175@nixpkgs.nixlore.dev>
References: <188175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188175#issuecomment-1229171266
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisected down to https://gitlab.com/graphviz/graphviz/-/commit/4291cc769a3eeef8b1c171e5479194733a4da6cd in `graphviz`. Might be a `graphviz` bug.
