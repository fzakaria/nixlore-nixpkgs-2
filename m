From: "CohenCyril" <CohenCyril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Coq setupHook searches paths of the form $prefix/lib/coq/$version which is not standard
Date: Wed, 02 Mar 2022 12:00:15 +0000
Message-ID: <113695.c1056850143@nixpkgs.nixlore.dev>
In-Reply-To: <113695@nixpkgs.nixlore.dev>
References: <113695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113695#issuecomment-1056850143
X-GitHub-Login: CohenCyril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would the relocation suffice to stop relying on `COQMF_COQLIB` / `COQLIB` and allow using `DESTROOT` or `DESTDIR` instead?

I believe so but I forgot whether I actually tested it...
