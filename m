From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Split out CoqIDE by default when Coq >= 8.14.
Date: Fri, 08 Jul 2022 13:52:09 +0000
Message-ID: <180385.c1179014676@nixpkgs.nixlore.dev>
In-Reply-To: <180385@nixpkgs.nixlore.dev>
References: <180385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180385#issuecomment-1179014676
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, if I add `release = { "8.15.2" = {}; };`, then I get a proper version. Should the `release` attribute list all known versions of CoqIDE? Maybe there is a better trick…

Rectification: the following works: `release = { "${coq.version}" = {}; };`.
