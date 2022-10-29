From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immudb: 1.3.2 -> 1.4.0
Date: Sat, 29 Oct 2022 10:23:45 +0000
Message-ID: <195822.c1295794825@nixpkgs.nixlore.dev>
In-Reply-To: <195822@nixpkgs.nixlore.dev>
References: <195822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195822#issuecomment-1295794825
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>But this package is missing a meta.platforms attribute. Suggest lib.platforms.unix.

it's not necessary, `buildGoModule` sets platforms to `go.meta.platforms` by default
