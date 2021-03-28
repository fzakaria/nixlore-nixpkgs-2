From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: copy/move LaTeXML outside of perl-packages
Date: Sun, 28 Mar 2021 13:29:03 +0000
Message-ID: <117740.c808897306@nixpkgs.nixlore.dev>
In-Reply-To: <117740@nixpkgs.nixlore.dev>
References: <117740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117740#issuecomment-808897306
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we make it like `pythonPackages`?

On the other hand, I have just checked `nixpkgs.wfuzz`, which uses `toPythonApplication`, and I am getting modules in my profile. I am not too fond of that – you end up with modules you are not supposed to touch, because they won't move in lockstep with your python.
