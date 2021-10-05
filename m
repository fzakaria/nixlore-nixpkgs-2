From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lib389 (from 389-ds-base)
Date: Tue, 05 Oct 2021 17:12:05 +0000
Message-ID: <140637.c934601914@nixpkgs.nixlore.dev>
In-Reply-To: <140637@nixpkgs.nixlore.dev>
References: <140637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140637#issuecomment-934601914
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not great at `python` packaging for `nixpkgs` so don't know how to create a derivation that is a library and an application which depends on its own library. Anyone want to tackle this or help me?

This is done via `toPythonApplication`. Read the manual: 

https://nixos.org/manual/nixpkgs/stable/#python

https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md
