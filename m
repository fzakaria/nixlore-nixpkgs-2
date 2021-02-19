From: "gares" <gares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Coq setupHook searches paths of the form $prefix/lib/coq/$version which is not standard
Date: Fri, 19 Feb 2021 15:41:16 +0000
Message-ID: <113695.c782155902@nixpkgs.nixlore.dev>
In-Reply-To: <113695@nixpkgs.nixlore.dev>
References: <113695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113695#issuecomment-782155902
X-GitHub-Login: gares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For Coq versions 8.6 and below, `DESTDIR` does not seem to work anyway, so we usually divert the `COQLIB` from its intended use or rely on other trickery if necessary

I think it used to support `DESTROOT` which was non standard and we fixed that (it still supports DESTROOT, just in case)
