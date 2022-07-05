From: "eliasp" <eliasp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qt/KDE applications segfault on start due to stale qmlcache
Date: Tue, 05 Jul 2022 18:28:12 +0000
Message-ID: <177720.c1175364336@nixpkgs.nixlore.dev>
In-Reply-To: <177720@nixpkgs.nixlore.dev>
References: <177720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177720#issuecomment-1175364336
X-GitHub-Login: eliasp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is an issue, which will ultimately not only affect NixOS, but also all other distributions/ISVs/etc. making use of [reproducible builds](https://reproducible-builds.org/) using a fixed timestamp, so it might make sense to raise this as an upstream issue or get someone from the Reproducible Builds project ppl on board…
