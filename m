From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ibus: fix typo in example
Date: Fri, 23 Oct 2020 02:01:54 +0000
Message-ID: <101404.c714860008@nixpkgs.nixlore.dev>
In-Reply-To: <101404@nixpkgs.nixlore.dev>
References: <101404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101404#issuecomment-714860008
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is intentional:

https://github.com/NixOS/nixpkgs/commit/e38970c60b638573068e9d42a4aa03d6bda1c7a0

It evokes escaping in `''` strings but I am not sure how exactly does it work since it is not actually escaped as far as Nix syntax is concerned.
