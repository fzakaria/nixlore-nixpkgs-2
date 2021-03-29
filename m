From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lib/testing-python: disable line length check
Date: Mon, 29 Mar 2021 12:34:00 +0000
Message-ID: <117219.c809340543@nixpkgs.nixlore.dev>
In-Reply-To: <117219@nixpkgs.nixlore.dev>
References: <117219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117219#issuecomment-809340543
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switching to `flake8` over `black` could be an option, we already use that for the python writers and it allows to disable specific stuff relatively easily, but maybe `black` can be customized as well.
