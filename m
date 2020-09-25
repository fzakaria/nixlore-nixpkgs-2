From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libvirt hooks run without bash context
Date: Fri, 25 Sep 2020 17:39:41 +0000
Message-ID: <98448.c699061242@nixpkgs.nixlore.dev>
In-Reply-To: <98448@nixpkgs.nixlore.dev>
References: <98448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98448#issuecomment-699061242
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, I work around this by simply excluding the shebang(s):

https://github.com/cole-h/nixos-config/blob/69c1a768b210c3b8e29075a8c53ce741f475c0b9/hosts/scadrial/modules/libvirt/default.nix#L4

Not really a solution, but a(nother) workaround for the time being.
