From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Introduce `types.orderOf`
Date: Mon, 14 Sep 2020 14:28:12 +0000
Message-ID: <97392.c692094487@nixpkgs.nixlore.dev>
In-Reply-To: <97392@nixpkgs.nixlore.dev>
References: <97392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97392#issuecomment-692094487
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m having doubt whether allowing arbitrary turing complete predicates (aka `before`) is the best way to model DAGs. There’s no way to have any static introspection in the ordering short of actually running all the `before` functions.
