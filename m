From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hunter: init at 1.3.5
Date: Wed, 21 Apr 2021 18:05:46 +0000
Message-ID: <120084.c824254695@nixpkgs.nixlore.dev>
In-Reply-To: <120084@nixpkgs.nixlore.dev>
References: <120084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120084#issuecomment-824254695
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just found out that zfs has detected an error on ``/nix/store/8is7s1sgnn9l1kgh2mzirw4b1pbd5r33-rustc-1.51.0/lib/rustlib/x86_64-unknown-linux-gnu/lib/liballoc-a640413d30ec809b.rlib``, so that is probably the problem, right?

I'll go look up how to force a rebuild.
