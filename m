From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] writers: use `callPackages` to import sub-groups of writers
Date: Fri, 28 Jul 2023 01:36:20 +0000
Message-ID: <245785.c1654846838@nixpkgs.nixlore.dev>
In-Reply-To: <245785@nixpkgs.nixlore.dev>
References: <245785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245785#issuecomment-1654846838
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is an old discussion: because of the current splicing method, some "natural" expressions break.

For me, it all started here:
https://github.com/NixOS/nixpkgs/issues/204303

But there are many complains about splicing running out there

https://github.com/NixOS/nixpkgs/issues/227327
https://github.com/NixOS/nixpkgs/issues/211340
