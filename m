From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package Request: Teapot, a compact, type-safe, 3D spreadsheet
Date: Fri, 26 Nov 2021 13:05:09 +0000
Message-ID: <147213.c979964423@nixpkgs.nixlore.dev>
In-Reply-To: <147213@nixpkgs.nixlore.dev>
References: <147213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147213#issuecomment-979964423
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm going to keep trying with the source today (it is an issue regarding mbslen not being recognized), but if I can't get that, then I will post the working one.

`mbslen` is just a warning, it can be fixed with a simple patch.

The more serious problems are compiling with FLTK support and build the docs. Maybe more patches are needed.

(On the other hand, it can be useful to package the already-given binary targz.)
