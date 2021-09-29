From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.05] element-desktop: build native modules
Date: Wed, 29 Sep 2021 21:25:44 +0000
Message-ID: <132633.c930557019@nixpkgs.nixlore.dev>
In-Reply-To: <132633@nixpkgs.nixlore.dev>
References: <132633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132633#issuecomment-930557019
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@benneti @sephii It seems you are both hitting a potentially packaging related bug that can also be found on arch as reported in vector-im/element-desktop#904. Even the broken `addIntialCheckpoints` is mentioned in vector-im/element-web#12721.

So I guess what we are seeing here are just symptoms of a broken search index, most likely caused by what is reported in matrix-org/seshat#102.
