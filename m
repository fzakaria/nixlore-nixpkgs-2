From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: consul VM tests are failing with lost consensus
Date: Tue, 16 Jun 2020 16:24:47 +0000
Message-ID: <90613.c644869780@nixpkgs.nixlore.dev>
In-Reply-To: <90613@nixpkgs.nixlore.dev>
References: <90613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90613#issuecomment-644869780
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMO we shouldn't even use `consul` attr, but always refer to concrete version, like `consul_0_9` or `consul_1_6`. Seamless major consul upgrade is fine in docs, but disaster in reality (happened twice to me).

That doesn't quite solve this particular problem, I know.
