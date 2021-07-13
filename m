From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next
Date: Tue, 13 Jul 2021 08:53:44 +0000
Message-ID: <129506.c878904047@nixpkgs.nixlore.dev>
In-Reply-To: <129506@nixpkgs.nixlore.dev>
References: <129506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129506#issuecomment-878904047
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Boostraps work now, but full python3 still won't build on neither darwin, so that's certainly a blocker:
- https://hydra.nixos.org/build/147600631
- https://hydra.nixos.org/build/147646604

At least the errors look like the underlying issue is the same.  /cc @NixOS/darwin-maintainers

EDIT: I wouldn't expect 3.9.6 bump to help this, but it could be retried.
