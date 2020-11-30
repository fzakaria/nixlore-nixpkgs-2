From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Warmux unstable-2017-10-20 is broken
Date: Mon, 30 Nov 2020 14:27:25 +0000
Message-ID: <105442.c735818275@nixpkgs.nixlore.dev>
In-Reply-To: <105442@nixpkgs.nixlore.dev>
References: <105442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105442#issuecomment-735818275
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot reproduce this on latest unstable. Can you try the following?

    $ nix-shell -I channel:nixos-unstable -p warmux
    $ warmux

Perhaps the issue, whatever it is, is already fixed. :-)
