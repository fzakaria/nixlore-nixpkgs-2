From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etcd: add package option
Date: Mon, 12 Dec 2022 20:54:24 +0000
Message-ID: <205827.c1347313566@nixpkgs.nixlore.dev>
In-Reply-To: <205827@nixpkgs.nixlore.dev>
References: <205827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205827#issuecomment-1347313566
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but that begs the question why are the 3.4 and 3.5 then packaged separately, if not for configuration ergonomics.

I added 3.4 with the intention of updating this module and others that depend on it to use it.

> > Why can't you override pkgs.etcd?

> I can

I don't see any reason to merge this PR then.
