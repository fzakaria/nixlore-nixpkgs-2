From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Possible conversion of the nixpkgs manual from docbook to mdbook
Date: Fri, 14 Oct 2022 16:50:46 +0000
Message-ID: <156309.c1279243270@nixpkgs.nixlore.dev>
In-Reply-To: <156309@nixpkgs.nixlore.dev>
References: <156309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156309#issuecomment-1279243270
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yes please

see also

* [Commonmark docs (NixOS RFC 0072)](https://github.com/NixOS/rfcs/blob/master/rfcs/0072-commonmark-docs.md)
* [Conversion to CommonMark Docs (nixpkgs project)](https://github.com/NixOS/nixpkgs/projects/37)
  * https://github.com/NixOS/nixpkgs/issues/105243

> one monolithic page

this is not usable on "slow" hardware.
it makes sense for print, but not for screen

workarounds

* https://ryantm.github.io/nixpkgs/
* https://github.com/NixOS/nixpkgs/pull/68020
  * https://gsc.io/70266391-48a6-49be-ab5d-acb5d7f17e76-nixpkgs/doc/nixpkgs-manual/html/index.html
  * https://stuff.samueldr.com/nixpkgs/manual/

challenges

* links
  * https://github.com/NixOS/nixpkgs/issues/127813
* syntax highlighting
  * client-side with highlight.js https://github.com/NixOS/rfcs/pull/72#discussion_r461388486
  * ideally done on the server (SSR) to produce plain html without javascript (less work for clients, pages load faster)
* (more challenges?)

possible solutions

* mdbook in Rust, also used for the Nix manual https://github.com/NixOS/rfcs/pull/72#issuecomment-663003944* markdown compiler in C https://github.com/NixOS/nixpkgs/issues/127813#issuecomment-866383957
