From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/make-options-doc: replace xslt with python where possible, remove olinkdb
Date: Mon, 23 Jan 2023 22:24:14 +0000
Message-ID: <212289.c1401089316@nixpkgs.nixlore.dev>
In-Reply-To: <212289@nixpkgs.nixlore.dev>
References: <212289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212289#issuecomment-1401089316
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This would break the table of contents in [flake.parts](https://flake.parts). I'm looking into what causes that.

> the XSLT pile of crap.

At least it lets me generate a table of contents easily, and manipulate the structure of the generated document. Doing that without docbook is going to be painful, so I'm glad docbook is still involved - for the time being.
