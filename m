From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ghdl: use gnat11 to unbreak build
Date: Mon, 01 Aug 2022 20:14:16 +0000
Message-ID: <184352.c1201665724@nixpkgs.nixlore.dev>
In-Reply-To: <184352@nixpkgs.nixlore.dev>
References: <184352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184352#issuecomment-1201665724
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Or actually, updating to ghdl 2.0.0 is trivial but still needs gnat11.

Yeah that was my conclusion as well.  Also I encountered some breakage in packages downstream of ghdl after the upgrade (`yosys-ghdl`, etc) but maybe there is an easy fix for it.
