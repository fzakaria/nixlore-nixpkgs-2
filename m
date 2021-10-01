From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python39Packages.pytest-xdist is non-deterministic
Date: Fri, 01 Oct 2021 17:56:25 +0000
Message-ID: <139292.c932439381@nixpkgs.nixlore.dev>
In-Reply-To: <139292@nixpkgs.nixlore.dev>
References: <139292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139292#issuecomment-932439381
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Proposed bytecode cleanup as https://github.com/NixOS/nixpkgs/pull/140179.

It does not fix all the packages above as some of them bypass pytest hook and run `py.test` directly. We can either port them to a hook or do the same manual cleanup.
