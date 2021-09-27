From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coq_8_14: init at 8.14+rc1
Date: Mon, 27 Sep 2021 19:55:47 +0000
Message-ID: <138274.c928220958@nixpkgs.nixlore.dev>
In-Reply-To: <138274@nixpkgs.nixlore.dev>
References: <138274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138274#issuecomment-928220958
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You can also run `ocamlfind query coq`.

OK, except that this has to be `ocamlfind query coq-core` to be relevant for Coq 8.14 (for instance, so that SerAPI works).

I propose to use the normal installation procedure, then using `mv` or `ln` to fix what is incorrect in the resulting layout. I've done a minimal patch to make `ocamlfind query` work and I tested it by building SerAPI with it. Cf. my last two commits.
