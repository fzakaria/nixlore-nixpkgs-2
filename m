From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: use stdenvNoCC when not building
Date: Wed, 24 Mar 2021 12:29:40 +0000
Message-ID: <117451.c805781412@nixpkgs.nixlore.dev>
In-Reply-To: <117451@nixpkgs.nixlore.dev>
References: <117451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117451#issuecomment-805781412
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

off-topic
Is it just me or is `stdenvNoCC` an ugly name? It contradicts itself. The _standard_ environment has a C compiler, so `stdenvNoCC` is _not_ standard. If we're going to use this more, what about `smallenv`?
Sorry if off-topic. Vote for `smallenv` with :+1: or :-1: reactions.
