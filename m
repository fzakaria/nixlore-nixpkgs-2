From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] documentation: add documentation for buildMaven
Date: Mon, 02 Nov 2020 19:24:02 +0000
Message-ID: <100660.c720675595@nixpkgs.nixlore.dev>
In-Reply-To: <100660@nixpkgs.nixlore.dev>
References: <100660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100660#issuecomment-720675595
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Content looks good, but it isn't incorporated into the manual yet.
Seems like you'll need to rename it to `maven.section.md` so make can write the xml file
https://github.com/NixOS/nixpkgs/blob/8b6e9818a5079102299c0ed54bae35bc27d9538c/doc/Makefile#L89

and reference it.
https://github.com/NixOS/nixpkgs/blob/29c4fc94cf4958df9717a3a880d8862eef1bf384/doc/languages-frameworks/index.xml#L21

Building the manual is documented here https://nixos.org/manual/nixos/stable/index.html#sec-writing-docs-building-the-manual
