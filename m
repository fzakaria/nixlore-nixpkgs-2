From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vmTools refactor: don't use huge `with pkgs;`
Date: Fri, 01 Oct 2021 14:04:36 +0000
Message-ID: <140070.c932258964@nixpkgs.nixlore.dev>
In-Reply-To: <140070@nixpkgs.nixlore.dev>
References: <140070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140070#issuecomment-932258964
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could.  I kept isolated single-use cases like this (or some of them at least), but I don't really care.  In the end it even turned out that `with pkgs;` didn't really cause the issue we encountered...
