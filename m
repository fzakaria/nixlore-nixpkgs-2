From: "liclac" <liclac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] bozohttpd: init
Date: Mon, 24 May 2021 10:42:03 +0000
Message-ID: <124210.c846954061@nixpkgs.nixlore.dev>
In-Reply-To: <124210@nixpkgs.nixlore.dev>
References: <124210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124210#issuecomment-846954061
X-GitHub-Login: liclac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I actually used `fetchpatch` at first, but I couldn't find a way to not make the CVS headers clash other than by pulling down the patches and editing out those hunks.

It works, but it's a bit dirty, and I'd love to not do this, if anyone could tell me how.
