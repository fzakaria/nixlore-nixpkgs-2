From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: stop static binaries referencing libs
Date: Wed, 23 Mar 2022 20:53:20 +0000
Message-ID: <156510.c1076809455@nixpkgs.nixlore.dev>
In-Reply-To: <156510@nixpkgs.nixlore.dev>
References: <156510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156510#issuecomment-1076809455
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, both `*-darwin` platforms seem completely broken, probably because of this.  I don't have any darwin at hand to test stuff, so I'll just revert this PR, right?  /cc https://github.com/NixOS/nixpkgs/pull/165406#issuecomment-1076805468
