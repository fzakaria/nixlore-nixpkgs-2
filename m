From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bootstrap-tools-cross: Rename bootstrap file jobs to be more descriptive
Date: Mon, 02 Oct 2023 08:20:49 +0000
Message-ID: <258540.c1742591576@nixpkgs.nixlore.dev>
In-Reply-To: <258540@nixpkgs.nixlore.dev>
References: <258540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258540#issuecomment-1742591576
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> IMO `-gnu` is not added because that will likely be the default in nixpkgs always and other chains should do it like musl.

I would much prefer we always use a full triple, e.g. `x86_64-unknown-linux-gnu`.  If you want easier automation, it'll be easier if every bootstrap platform consistently uses the same format.
